import { execFileSync } from 'node:child_process'
import {
  cpSync,
  mkdirSync,
  mkdtempSync,
  readFileSync,
  writeFileSync,
  rmSync,
  copyFileSync,
} from 'node:fs'
import { tmpdir } from 'node:os'
import { resolve, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import { parseArgs } from 'node:util'
import { catalog } from './catalog.mjs'
import { generate } from './generate.mjs'

const root = fileURLToPath(new URL('../', import.meta.url))
const dev = join(root, 'dev')
const { values } = parseArgs({
  options: {
    'output-directory': { type: 'string' },
    'update-readers': { type: 'boolean' },
    'readers-only': { type: 'boolean' },
  },
})
const out = resolve(values['output-directory'] ?? join(root, 'dist/dev'))
const plugin = 'tm-webhooks'
const api = catalog()

// Check in the readers so a fresh PowerShell checkout needs no JS runtime.
for (const game of ['turbo', 'next']) {
  const path = join(dev, 'probe', game + '.as')
  const source = generate(api, game)
  if (values['update-readers']) writeFileSync(path, source)
  else if (readFileSync(path, 'utf8').replaceAll('\r\n', '\n') !== source)
    throw new Error(
      'Outdated ' + game + ' reader. Run node dev/build.mjs --update-readers'
    )
}
if (values['readers-only']) process.exit(0)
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
  console.log('Created ' + join(out, plugin + '.op'))
} finally {
  rmSync(temp, { recursive: true, force: true })
}
