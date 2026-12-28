import { createServer as tcpServer, isIPv4 } from 'node:net'
import { createServer as httpServer } from 'node:http'
import { Buffer } from 'node:buffer'
import { Framer, decode } from './protocol.mjs'

const loopback = '127.0.0.1'
export const lanHost = '10.0.1.2'
const maxHistory = 32 * 1024 * 1024

export function isLanClient(address) {
  return isIPv4(address) && address.startsWith('10.0.1.')
}

export async function listen({
  api,
  page,
  inventory,
  replay,
  lan = false,
  sender,
  tcpPort = 8765,
  httpPort = 8766,
}) {
  if (sender !== undefined && !isIPv4(sender))
    throw new Error('Expected a single IPv4 address for --sender')
  const host = lan ? lanHost : loopback
  const canRead = lan ? isLanClient : address => address === loopback
  const canSubmit = address =>
    canRead(address) || (sender !== undefined && address === sender)
  let peer = null,
    session = null,
    history = [],
    webhooks = [],
    size = 0,
    seq = 0,
    lastError = '',
    lastWebhookError = ''
  function newStream() {
    let ready = false
    return packet => {
      const { summary, codes, events } = decode(packet, api, session?.codes)
      if (codes) {
        if (ready) throw new Error('Unexpected second dictionary')
        session = { game: summary.game, packet, codes }
        history = []
        size = 0
        lastError = ''
        ready = true
      } else {
        if (!ready || summary.game !== session.game)
          throw new Error('Missing game dictionary')
        history.push({ packet, summary: { ...summary, id: ++seq }, events })
        size += packet.length
        while (size > maxHistory || history.length > 600)
          size -= history.shift().packet.length
      }
    }
  }
  if (replay) {
    const reader = new Framer()
    reader.push(replay, newStream())
    if (reader.filled || !history.length) throw new Error('Incomplete capture')
  }
  const tcp = tcpServer(socket => {
    if (peer || !canSubmit(socket.remoteAddress)) {
      socket.destroy()
      return
    }
    peer = socket
    const input = new Framer()
    const accept = newStream()
    socket.setNoDelay(true)
    socket.setTimeout(6500, () => socket.destroy())
    socket.on('error', () => socket.destroy())
    socket.on('close', () => {
      if (input.filled)
        lastError =
          'Disconnected during a frame. The partial frame was discarded.'
      if (peer === socket) peer = null
    })
    socket.on('data', chunk => {
      try {
        input.push(chunk, packet => {
          accept(packet)
          // The sender subtracts acknowledged bytes from its in-flight budget.
          if (!socket.write(packet.subarray(0, 4))) {
            socket.pause()
            socket.once('drain', () => socket.resume())
          }
        })
      } catch (e) {
        lastError = e.message
        socket.destroy()
      }
    })
  })
  const http = httpServer(async (req, res) => {
    const send = (code, data = '', type = 'text/plain; charset=utf-8') => {
      res.writeHead(code, {
        'Content-Type': type,
        'Cache-Control': 'no-store',
        'X-Content-Type-Options': 'nosniff',
        'Content-Security-Policy':
          "default-src 'none'; connect-src 'self'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'",
        'Cross-Origin-Resource-Policy': 'same-origin',
      })
      res.end(data)
    }
    const json = obj => send(200, JSON.stringify(obj), 'application/json')
    try {
      const path = req.url
      const webhook = req.method === 'POST' && path === '/webhook'
      // An explicitly allowed game PC may send data, but the inspector and
      // every read endpoint remain limited to the receiver's local network.
      const allowed = webhook ? canSubmit : canRead
      if (!allowed(req.socket.remoteAddress))
        return send(403, 'Client outside the receiver LAN')
      const reject = (code, message) => {
        if (webhook) lastWebhookError = message
        return send(code, message)
      }
      const port = http.address().port
      const hosts = [host + ':' + port]
      if (!lan) hosts.push('localhost:' + port)
      if (!hosts.includes(req.headers.host))
        return reject(403, 'Unexpected receiver host or port')
      if (
        req.headers.origin !== undefined &&
        req.headers.origin !== 'http://' + req.headers.host
      )
        return reject(403, 'Unexpected request origin')
      if (webhook) {
        const parts = []
        let bytes = 0
        for await (const part of req) {
          bytes += part.length
          if (bytes > 256 * 1024) return reject(413, 'Webhook exceeds 256 KiB')
          parts.push(part)
        }
        const text = Buffer.concat(parts).toString('utf8')
        let event
        try {
          event = JSON.parse(text)
        } catch {
          return reject(400, 'Invalid JSON')
        }
        if (!event || typeof event.type !== 'string')
          return reject(400, 'Expected webhook type')
        lastWebhookError = ''
        webhooks.unshift({ id: ++seq, name: event.type.slice(0, 80), text })
        if (webhooks.length > 40) webhooks.pop()
        return send(204)
      }
      if (req.method !== 'GET') return send(405)
      if (path === '/') return send(200, page, 'text/html; charset=utf-8')
      if (path === '/inventory')
        return send(200, inventory, 'text/html; charset=utf-8')
      if (path === '/status') {
        const events = []
        for (let i = history.length - 1; i >= 0 && events.length < 150; i--) {
          const frame = history[i]
          for (const event of frame.events) {
            events.push({
              ...event,
              id: frame.summary.id,
              frame: frame.summary.frame,
            })
            if (events.length === 150) break
          }
        }
        return json({
          connected: !!peer,
          game: session?.game,
          lastError,
          lastWebhookError,
          size,
          frames: history.map(f => f.summary),
          events,
          webhooks: webhooks.map(({ id, name }) => ({ id, name })),
        })
      }
      if (path === '/capture') {
        if (!session || !history.length) return send(404, 'No capture yet')
        res.setHeader(
          'Content-Disposition',
          'attachment; filename="race-' +
            session.game +
            '-' +
            Date.now() +
            '.tmw"'
        )
        return send(
          200,
          Buffer.concat([session.packet, ...history.map(f => f.packet)]),
          'application/octet-stream'
        )
      }
      const m = /^\/(frame|raw|webhook)\/(\d+)$/.exec(path)
      if (m) {
        const id = Number(m[2])
        if (m[1] === 'webhook') {
          const hook = webhooks.find(w => w.id === id)
          return hook ? send(200, hook.text, 'application/json') : send(404)
        }
        const entry = history.find(f => f.summary.id === id)
        if (!entry) return send(404, 'Frame expired')
        if (m[1] === 'raw')
          return send(200, entry.packet, 'application/octet-stream')
        return json({
          summary: entry.summary,
          rows: decode(entry.packet, api, session.codes, true).rows,
        })
      }
      return send(404)
    } catch {
      if (!res.headersSent) send(500, 'Receiver error')
      else res.destroy()
    }
  })
  function bind(server, port) {
    return new Promise((resolve, reject) => {
      server.once('error', reject)
      server.listen(port, host, () => {
        server.off('error', reject)
        resolve()
      })
    })
  }
  function close() {
    peer?.destroy()
    http.closeAllConnections?.()
    tcp.close()
    http.close()
  }
  try {
    if (!replay) await bind(tcp, tcpPort)
    await bind(http, httpPort)
  } catch (e) {
    close()
    throw e
  }
  return {
    close,
    host,
    tcpPort: tcp.address()?.port,
    httpPort: http.address().port,
  }
}
