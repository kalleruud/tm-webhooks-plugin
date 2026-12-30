import { createServer as tcpServer, isIPv4 } from 'node:net'
import { createServer as httpServer } from 'node:http'
import { Buffer } from 'node:buffer'
import { readCapture } from '../selection.mjs'
import { Framer, decode, HEADER } from './protocol.mjs'
import { Recorder } from './recorder.mjs'
import { selectNetwork } from './network.mjs'

function bind(server, host, port) {
  return new Promise((resolve, reject) => {
    server.once('error', reject)
    server.listen(port, host, () => {
      server.off('error', reject)
      resolve()
    })
  })
}

export async function listen({
  api,
  recordingDirectory,
  captureFile,
  reserveBytes,
  network = selectNetwork('127.0.0.1'),
  sender,
  tcpPort = 8765,
  httpPort = 8766,
  log = () => {},
  reportError = console.error,
}) {
  if (sender !== undefined && !isIPv4(sender))
    throw new Error('Expected a single IPv4 address for --sender')
  const { host } = network
  const recorder = new Recorder({
    directory: recordingDirectory,
    api,
    reserveBytes,
  })
  const canSubmit = address =>
    network.accepts(address) || (sender !== undefined && address === sender)

  let peer
  const tcp = tcpServer(socket => {
    if (peer || !canSubmit(socket.remoteAddress)) {
      socket.destroy()
      return
    }
    const input = new Framer()
    let codes, selection, game
    function configure(name) {
      selection = readCapture(api, captureFile)(name)
      if (!selection.config.count)
        throw new Error('No fields selected for ' + name)
      game = name
    }
    function finish(error) {
      if (peer?.socket !== socket) return
      peer = undefined
      const problem =
        error || (input.filled ? 'Disconnected during a partial frame' : null)
      if (problem) reportError('Diagnostics interrupted:', problem)
      try {
        const info = recorder.close(problem)
        if (info) log('Closed', info.id, info.samples, 'samples')
      } catch (e) {
        reportError('Recording finalization failed:', e.message)
      }
      socket.destroy()
    }
    peer = { socket, finish }
    socket.setNoDelay(true)
    socket.setTimeout(6500, () => finish('Connection timed out'))
    socket.on('error', e => finish(e.message))
    socket.on('close', () => finish())
    socket.on('data', chunk => {
      try {
        let backpressure = false
        input.push(chunk, packet => {
          // The mode-5 request and SEL1 reply are connection controls only.
          // Neither contributes to the raw file or the packet ACK budget.
          if (packet[13] === 5) {
            const name = [null, 'turbo', 'next'][packet[12]]
            if (
              selection ||
              !name ||
              packet.length !== HEADER ||
              packet.toString('latin1', 4, 8) !== 'TMW1' ||
              packet.readUInt32LE(8) !== api.schema
            )
              throw new Error('Invalid selection request or inventory mismatch')
            configure(name)
            socket.write(selection.reply)
            return
          }
          const result = decode(
            packet,
            api,
            codes,
            false,
            selection?.full ? undefined : selection?.allowed
          )
          if (game && result.summary.game !== game)
            throw new Error('Game changed during capture')
          if (result.codes) {
            if (codes) throw new Error('Unexpected second dictionary')
            // Older senders can only satisfy an unrestricted capture.
            if (!selection) {
              configure(result.summary.game)
              if (!selection.full)
                throw new Error(
                  'Rebuild the diagnostics plugin to select fields'
                )
            }
            const id = recorder.start(packet, result.summary, selection.config)
            codes = result.codes
            log(
              'Recording',
              id,
              selection.config.count + '/' + selection.total,
              'fields'
            )
          } else {
            if (!codes || result.summary.game !== recorder.active.metadata.game)
              throw new Error('Missing or mismatched game dictionary')
            recorder.append(packet, result.summary)
          }
          // The sender releases its in-flight byte budget on this reply.
          // Never acknowledge a packet before both writes have succeeded.
          if (!socket.write(packet.subarray(0, 4))) backpressure = true
        })
        if (backpressure) {
          socket.pause()
          socket.once('drain', () => socket.resume())
        }
      } catch (e) {
        finish(e.message)
      }
    })
  })

  const http = httpServer(async (req, res) => {
    function reject(status, code) {
      res.writeHead(status, { 'Content-Type': 'application/json' })
      res.end(JSON.stringify({ code }))
    }
    const address = req.socket.remoteAddress
    if (!canSubmit(address)) return reject(403, 'FORBIDDEN')
    const port = http.address().port
    const hosts = [host + ':' + port]
    if (host === '127.0.0.1') hosts.push('localhost:' + port)
    if (!hosts.includes(req.headers.host)) return reject(403, 'INVALID_HOST')
    if (
      req.headers.origin !== undefined &&
      req.headers.origin !== 'http://' + req.headers.host
    )
      return reject(403, 'INVALID_ORIGIN')
    if (req.url !== '/webhook') return reject(404, 'NOT_FOUND')
    if (req.method !== 'POST') return reject(405, 'POST_REQUIRED')

    // A request started on one connection must not be attached to a later one.
    const source =
      peer?.socket.remoteAddress === address ? recorder.active : null
    const parts = []
    let size = 0
    try {
      for await (const part of req) {
        size += part.length
        if (size > 256 * 1024) return reject(413, 'BODY_TOO_LARGE')
        parts.push(part)
      }
    } catch {
      return reject(400, 'INCOMPLETE_BODY')
    }
    const bytes = Buffer.concat(parts, size)
    let event
    try {
      event = JSON.parse(
        new TextDecoder('utf-8', { fatal: true }).decode(bytes)
      )
    } catch {
      return reject(400, 'INVALID_JSON')
    }
    if (typeof event?.type !== 'string') return reject(400, 'MISSING_TYPE')
    try {
      recorder.webhook(bytes, source, event.source?.game)
    } catch (e) {
      reportError('Webhook recording failed:', e.message)
      return reject(503, 'STORAGE_ERROR')
    }
    res.writeHead(204)
    res.end()
  })
  function close() {
    peer?.finish()
    if (tcp.listening) tcp.close()
    if (http.listening) {
      http.close()
      http.closeAllConnections?.()
    }
  }
  try {
    await bind(tcp, host, tcpPort)
    await bind(http, host, httpPort)
  } catch (e) {
    close()
    throw e
  }
  return {
    close,
    host,
    tcpPort: tcp.address().port,
    httpPort: http.address().port,
  }
}
