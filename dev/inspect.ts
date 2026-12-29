import inventory from '../docs/race-diagnostics-apis.html' with { type: 'text' }
import { catalog } from './catalog.mjs'
import { receiverUrls, selectNetwork } from './receiver/network.mjs'
import { parseArgs } from 'node:util'
import { listen } from './receiver/server.mjs'
import { homedir } from 'node:os'
import { join } from 'node:path'

try {
  const {
    values: { host, sender },
  } = parseArgs({
    args: process.argv.slice(2),
    options: { host: { type: 'string' }, sender: { type: 'string' } },
  })
  const network = selectNetwork(host)
  const recordingDirectory = join(
    homedir(),
    '.local',
    'share',
    'tm-webhooks',
    'recordings'
  )
  const server = await listen({
    network,
    sender,
    api: catalog(inventory),
    recordingDirectory,
    log: console.log,
  })
  const urls = receiverUrls(server)
  console.log('TM Webhooks LAN recorder')
  console.log('Local diagnostics → Receiver URL   ' + urls.diagnostics)
  console.log('Webhook → Endpoint URL             ' + urls.webhook)
  console.log('Recordings                         ' + recordingDirectory)
  console.log('Accepting ' + network.subnet + (sender ? ' and ' + sender : ''))
  if (network.host === '127.0.0.1') console.log('Local machine only.')
  console.log(
    'Use --host=<local IPv4> to select a different interface. Ctrl+C stops recording.'
  )
  process.once('SIGINT', server.close)
  process.once('SIGTERM', server.close)
} catch (error) {
  console.error('Could not start the LAN recorder.', error)
  process.exitCode = 1
}
