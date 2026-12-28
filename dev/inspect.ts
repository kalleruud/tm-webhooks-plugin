import inventory from '../docs/race-diagnostics-apis.html' with { type: 'text' }
import page from './receiver/viewer.html' with { type: 'text' }
import { catalog } from './catalog.mjs'
import { listen } from './receiver/server.mjs'
import { homedir } from 'node:os'
import { join, resolve } from 'node:path'

try {
  const args = process.argv.slice(2)
  const file = args.find(name => name.toLowerCase().endsWith('.tmw'))
  const sender = args
    .find(arg => arg.startsWith('--sender='))
    ?.slice('--sender='.length)
  const recordingDirectory = join(
    homedir(),
    '.local',
    'share',
    'tm-webhooks',
    'recordings'
  )
  const server = await listen({
    lan: true,
    sender,
    api: catalog(inventory),
    inventory,
    page,
    replayFile: file ? resolve(file) : undefined,
    recordingDirectory,
  })
  const url = 'http://' + server.host + ':' + server.httpPort
  const mode = file
    ? 'Viewing a saved capture'
    : 'Diagnostics       ' + server.host + ':' + server.tcpPort
  console.log(
    'TM Webhooks LAN receiver\n\n  Race inspector    ' +
      url +
      '\n  ' +
      mode +
      '\n  Optional webhooks ' +
      url +
      '/webhook\n\nInspector restricted to 10.0.1.0/24. Ctrl+C closes the recording and stops the receiver.'
  )
  if (!file) console.log('Continuous recordings: ' + recordingDirectory)
  if (sender) console.log('Additional submission-only client: ' + sender)
  function stop() {
    server.close()
    process.exit(0)
  }
  process.once('SIGINT', stop)
  process.once('SIGTERM', stop)
} catch (error) {
  console.error(
    'Could not start the LAN receiver. Check the address and ports 8765 and 8766.',
    error
  )
  process.exitCode = 1
}
