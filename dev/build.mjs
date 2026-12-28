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
import { catalog } from './catalog.mjs'
import { generate } from './generate.mjs'

const root = fileURLToPath(new URL('../', import.meta.url))
const dev = join(root, 'dev')
const out = resolve(root, 'dist/dev')
const plugin = 'tm-webhooks-dev'
const temp = mkdtempSync(join(tmpdir(), 'tm-webhooks-'))
const api = catalog(
  readFileSync(join(root, 'docs/race-diagnostics-apis.html'), 'utf8')
)

function zip(name, dir, files) {
  const archive = join(temp, name)
  execFileSync('zip', ['-qr', archive, ...files], { cwd: dir })
  copyFileSync(archive, join(out, name))
}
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
  for (const game of ['turbo', 'next']) {
    writeFileSync(join(stage, 'probe', game + '.as'), generate(api, game))
  }
  zip(plugin + '.op', stage, ['info.toml', 'src', 'probe'])
  // Only replace our generated staging directory. Never zip the user's dist tree.
  const staged = join(out, plugin)
  rmSync(staged, { recursive: true, force: true })
  cpSync(stage, staged, { recursive: true })
  console.log('Created ' + join(out, plugin + '.op'))
  if (process.argv.includes('--windows')) {
    const exe = 'RaceReceiver.exe'
    execFileSync(
      'bun',
      [
        'build',
        '--compile',
        '--target=bun-windows-x64-baseline',
        '--no-compile-autoload-dotenv',
        '--no-compile-autoload-bunfig',
        join(dev, 'inspect.ts'),
        '--outfile',
        join(temp, exe),
      ],
      { stdio: 'inherit', cwd: root }
    )
    writeFileSync(
      join(temp, 'Install.cmd'),
      readFileSync(join(dev, 'install.cmd'), 'utf8').replace(/\r?\n/g, '\r\n')
    )
    copyFileSync(
      join(root, 'docs/diagnostics.md'),
      join(temp, 'Instructions.md')
    )
    zip('tm-webhooks-windows.zip', temp, [
      plugin + '.op',
      exe,
      'Install.cmd',
      'Instructions.md',
    ])
    console.log('Created ' + join(out, 'tm-webhooks-windows.zip'))
  }
} finally {
  rmSync(temp, { recursive: true, force: true })
}
