// node tests/ghosts/run.mjs on Linux with g++ and angelscript-dev.
import { execFileSync } from 'node:child_process'
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'

const tmp = mkdtempSync(join(tmpdir(), 'tmw-gbx-test-'))
const bytes = (...items) => Buffer.concat(items.map(i => Buffer.from(i)))
const u = n => {
  const b = Buffer.alloc(4)
  b.writeUInt32LE(n)
  return b
}
const str = s => bytes(u(s.length), s)
const chunk = (id, data) =>
  bytes(u(0x03092000 + id), 'PIKS', u(data.length), data)
const end = u(0xfacade01)
const map = bytes(u(0x40000000), str('track'))
function container(type, size, packed) {
  const head = bytes('GBX', [6, 0], 'BUCR', u(type), u(0), u(1), u(0))
  return bytes(head, u(size), u(packed.length), packed)
}

function gbx(type, body) {
  // LZO literal run followed by the end marker.
  const packed = bytes(
    body.length <= 238 ? [17 + body.length] : [0, body.length - 18],
    body,
    [17, 0, 0]
  )
  return container(type, body.length, packed)
}

function fixture(count, time = 32100) {
  const body = bytes(
    count ? bytes(u(0x03093014), u(10), u(count)) : [],
    chunk(5, u(time)),
    chunk(8, u(1)),
    chunk(11, bytes(u(2), u(12345), u(0), u(time), u(0))),
    u(0x0309200f),
    str('driver'),
    u(0x03092010),
    map,
    end
  )
  return gbx(count ? 0x03093000 : 0x03092000, body)
}
const ghost = fixture(0)
function index(entries) {
  const slots = entries.map(([file, context, time], i) =>
    bytes(
      str(file),
      [0],
      Buffer.alloc(8),
      u(ghost.length),
      u(0),
      u(1),
      str(context),
      [0],
      i ? u(0x40000001) : bytes(u(3), map),
      u(time)
    )
  )
  return gbx(
    0x031b7000,
    bytes(u(0x031b7000), u(1), u(entries.length), ...slots, end)
  )
}

try {
  const files = {
    before: index([['1.Ghost.Gbx', 'Arcade_0', 34000]]),
    after: index([
      ['1.Ghost.Gbx', 'Arcade_0', 32100],
      ['2.Ghost.Gbx', 'Arcade_1', 34000],
      ['3.Ghost.Gbx', 'Medal', 32100],
      ['../.Ghost.Gbx', 'Arcade_2', 32100],
    ]),
    bad: container(0x031b7000, 32, bytes([64, 0])),
    // 2,049 literals then a state-4 match copying the first three bytes.
    long: container(
      0x03092000,
      2052,
      bytes(
        [0],
        Buffer.alloc(7),
        [246],
        'abc',
        Buffer.alloc(2046),
        [0, 0, 17, 0, 0]
      )
    ),
    stale: fixture(0, 33000),
    ghost,
    partial: ghost.subarray(0, -1),
    replay: fixture(1),
    multi: fixture(2),
  }
  for (const [file, data] of Object.entries(files))
    writeFileSync(join(tmp, file), data)
  const runner = join(tmp, 'runner')
  execFileSync(
    'g++',
    [
      '-std=c++20',
      '-DAS_DEBIAN_LIB',
      'tests/ghosts/runner.cpp',
      '-langelscript',
      '-langelscript-addon',
      '-o',
      runner,
    ],
    { stdio: 'inherit' }
  )
  for (const game of ['TURBO', 'TMNEXT']) {
    const source = [
      'src/services/Models.as',
      'src/adapters/GameAdapter.as',
      'tests/ghosts/host.as',
      'src/Settings.as',
      'src/services/Requests.as',
      'tests/ghosts/delivery.as',
      'src/ghosts/Archive.as',
      'src/ghosts/Turbo.as',
      'src/ghosts/TurboGbx.as',
      'src/ghosts/Next.as',
      game === 'TURBO' ? 'tests/ghosts/test.as' : 'tests/ghosts/next.as',
    ]
      .map(f => {
        const code = readFileSync(f, 'utf8')
        if (f.endsWith('/Models.as'))
          return code.split('class PendingWebhook')[0]
        if (f.endsWith('/GameAdapter.as'))
          return code.split('LaunchThrottle@ ThrottleFor')[0]
        return code
      })
      .join('\n')
      .replace(/^\[Setting .*\]$/gm, '')
      .replace(/^#if (TURBO|TMNEXT)\n([\s\S]*?)^#endif/gm, (_, flag, block) =>
        flag === game ? block : ''
      )
      .replaceAll('Json::Value@', 'dictionary@')
      .replaceAll('.Resize', '.resize')
      .replaceAll('.RemoveAt', '.removeAt')
      .replaceAll('.DeleteAll', '.deleteAll')
      .replaceAll('.Exists', '.exists')
      .replaceAll('.Get(', '.get(')
      .replaceAll('.Length', '.length()')
      .replaceAll('.InsertLast', '.insertLast')
      .replaceAll('.SubStr', '.substr')
      .replaceAll('.IndexOf', '.findFirst')
      .replaceAll('.LastIndexOf', '.findLast')
    writeFileSync(join(tmp, 'test.as'), source)
    execFileSync(runner, ['test.as'], { cwd: tmp, stdio: 'inherit' })
    console.log('Verified ghost capture for ' + game)
  }
} finally {
  rmSync(tmp, { recursive: true, force: true })
}
