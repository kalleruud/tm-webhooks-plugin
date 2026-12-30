import { execFileSync } from 'node:child_process'
import {
  cpSync,
  existsSync,
  mkdirSync,
  mkdtempSync,
  readFileSync,
  renameSync,
  writeFileSync,
  rmSync,
  copyFileSync,
} from 'node:fs'
import { tmpdir } from 'node:os'
import { resolve, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { catalog, inventory } from './catalog.mjs'
import { generate } from './generate.mjs'

const root = fileURLToPath(new URL('../', import.meta.url))
const dev = join(root, 'dev')
const out = resolve(root, 'dist/dev')
const plugin = 'tm-webhooks'
const rows = inventory()
const api = catalog(rows)
const update = process.argv.includes('--update-readers')
const docs = join(root, 'docs/race-diagnostics-apis.html')
const html = readFileSync(docs, 'utf8')
const tag = '<script id="inventory" type="application/json">'
const raw = html.split(tag)[1]?.split('</script>')[0]
if (!raw) throw new Error('Missing inventory in ' + docs)
if (JSON.stringify(JSON.parse(raw)) !== JSON.stringify(rows)) {
  if (!update)
    throw new Error(
      'Outdated API documentation. Run node dev/build.mjs --update-readers'
    )
  const json = JSON.stringify(rows, null, 2).replaceAll('<', '\\u003c')
  writeFileSync(
    docs,
    html.replace(
      raw,
      () => '\n      ' + json.replaceAll('\n', '\n      ') + '\n    '
    )
  )
}

// Check in the readers so a fresh PowerShell checkout needs no JS runtime.
for (const game of ['turbo', 'next']) {
  const path = join(dev, 'probe', game + '.as')
  const source = generate(api, game)
  if (update) writeFileSync(path, source)
  else if (readFileSync(path, 'utf8').replaceAll('\r\n', '\n') !== source)
    throw new Error(
      'Outdated ' + game + ' reader. Run node dev/build.mjs --update-readers'
    )
}
if (process.argv.includes('--readers-only')) process.exit(0)
const temp = mkdtempSync(join(tmpdir(), 'tm-webhooks-'))
try {
  mkdirSync(out, { recursive: true })
  const stage = join(temp, plugin)
  mkdirSync(stage)
  cpSync(join(root, 'src'), join(stage, 'src'), { recursive: true })
  cpSync(join(dev, 'probe'), join(stage, 'probe'), { recursive: true })
  const manifest = readFileSync(join(root, 'info.toml'), 'utf8')
    .replace(/^name = .+$/m, 'name = "TM Webhooks (Development)"')
    .replace(/^siteid = .+\r?\n/m, '')
  writeFileSync(join(stage, 'info.toml'), manifest)
  const archive = join(temp, plugin + '.op')
  execFileSync('zip', ['-qr', archive, 'info.toml', 'src', 'probe'], {
    cwd: stage,
  })
  copyFileSync(archive, join(out, plugin + '.op'))
  const legacy = join(out, 'tm-webhooks-dev.op')
  if (existsSync(legacy)) {
    const backup = existsSync(legacy + '.disabled')
      ? legacy + '.' + Date.now() + '.disabled'
      : legacy + '.disabled'
    renameSync(legacy, backup)
  }
  // Only replace our generated staging directory. Never zip the user's dist tree.
  const staged = join(out, plugin)
  rmSync(staged, { recursive: true, force: true })
  cpSync(stage, staged, { recursive: true })
  console.log('Created ' + join(out, plugin + '.op'))
} finally {
  rmSync(temp, { recursive: true, force: true })
}
