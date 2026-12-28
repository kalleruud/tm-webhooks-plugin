import inventory from '../docs/race-diagnostics-apis.html' with { type: 'text' }
import { catalog } from './catalog.mjs'
import { listen } from './receiver/server.mjs'
import { homedir } from 'node:os'
import { join } from 'node:path'

try {
  const args = process.argv.slice(2)
  if (args.length > 1 || (args.length && !args[0].startsWith('--sender=')))
    throw new Error('Usage: bun dev/inspect.ts [--sender=IPv4]')
  const sender = args[0]?.slice('--sender='.length)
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
    recordingDirectory,
    log: console.log,
  })
  console.log('TM Webhooks LAN recorder')
  console.log('Diagnostics       ' + server.host + ':' + server.tcpPort)
  console.log(
    'Optional webhooks http://' +
      server.host +
      ':' +
      server.httpPort +
      '/webhook'
  )
  console.log('Recordings        ' + recordingDirectory)
  console.log(
    'Accepting 10.0.1.0/24' +
      (sender ? ' and ' + sender : '') +
      '. Ctrl+C closes the recording.'
  )
  process.once('SIGINT', server.close)
  process.once('SIGTERM', server.close)
} catch (error) {
  console.error('Could not start the LAN recorder.', error)
  process.exitCode = 1
}
