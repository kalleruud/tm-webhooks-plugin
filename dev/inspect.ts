import inventory from '../docs/race-diagnostics-apis.html' with { type: 'text' }
import page from './receiver/viewer.html' with { type: 'text' }
import { catalog } from './catalog.mjs'
import { listen } from './receiver/server.mjs'
import { readFileSync, statSync } from 'node:fs'

try {
  const file = process.argv
    .slice(2)
    .find(name => name.toLowerCase().endsWith('.tmw'))
  if (file && statSync(file).size > 36 * 1024 * 1024)
    throw new Error('Capture is larger than the receiver buffer')
  const server = await listen({
    api: catalog(inventory),
    inventory,
    page,
    replay: file ? readFileSync(file) : undefined,
  })
  const url = 'http://127.0.0.1:' + server.httpPort
  const mode = file
    ? 'Viewing a saved capture'
    : 'Diagnostics       127.0.0.1:' + server.tcpPort
  console.log(
    'TM Webhooks local receiver\n\n  Race inspector    ' +
      url +
      '\n  ' +
      mode +
      '\n  Optional webhooks ' +
      url +
      '/webhook\n\nKeep this window open. Ctrl+C closes the receiver and clears its memory.'
  )
  if (process.platform === 'win32') {
    const system = process.env.SystemRoot ?? 'C:\\Windows'
    Bun.spawn([
      system + '\\System32\\rundll32.exe',
      'url.dll,FileProtocolHandler',
      url,
    ])
  }
  process.once('SIGINT', () => {
    server.close()
    process.exit(0)
  })
} catch (error) {
  console.error(
    'Could not start the local receiver. Check whether ports 8765 and 8766 are already in use.',
    error
  )
  process.exitCode = 1
}
