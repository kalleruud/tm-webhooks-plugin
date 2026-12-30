// Run with the AngelScript SDK sample runner on PATH: node tests/telemetry.mjs
import { execFileSync } from 'node:child_process'
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'

const read = path => readFileSync(new URL(path, import.meta.url), 'utf8')

// Compile the production observation and tracking code. Stop at the unrelated
// HTTP, factory and map bindings, which the SDK runner doesn't provide.
function source(path, boundary, game) {
  const code = read('../src/' + path + '.as')
  if (boundary && !code.includes(boundary)) throw Error('Missing ' + boundary)
  return (boundary ? code.slice(0, code.indexOf(boundary)) : code)
    .replace(
      /^#if TMNEXT\n(.*)\n#elif TURBO\n(.*)\n#endif$/gm,
      game === 'Next' ? '$1' : '$2'
    )
    .replace(/^#if .*$/gm, '')
    .replace(/^#endif$/gm, '')
    .replaceAll('.Length', '.length()')
    .replaceAll('.RemoveAt(', '.removeAt(')
    .replaceAll('.Resize(', '.resize(')
    .replaceAll('.IsEmpty()', '.isEmpty()')
    .replaceAll('.InsertLast(', '.insertLast(')
}

const dir = mkdtempSync(join(tmpdir(), 'telemetry-'))
try {
  for (const game of ['Turbo', 'Next']) {
    const script = join(dir, game + '.as')
    writeFileSync(
      script,
      [
        source('services/Models', 'class PendingWebhook'),
        source('services/LaunchThrottle'),
        source('services/DrivingStatistics'),
        source('services/RoundTracker'),
        source('adapters/GameAdapter', 'GameAdapter@ CreateGameAdapter', game),
        game === 'Turbo' ? source('services/TurboHotSeatCapture') : '',
        source(
          'adapters/' + game + 'GameAdapter',
          'MapSnapshot@ Read' + game + 'Map'
        ),
        read('telemetry.as'),
        read('telemetry-' + game.toLowerCase() + '.as'),
      ].join('\n')
    )
    execFileSync(process.env.ASRUN || 'asrun', [script], { stdio: 'inherit' })
  }
} finally {
  rmSync(dir, { recursive: true, force: true })
}
