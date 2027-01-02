// Plays the scenarios that README.md describes.
import assert from 'node:assert/strict'
import { spawn, spawnSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { once } from 'node:events'
import { existsSync, mkdirSync, readFileSync, rmSync, statSync } from 'node:fs'
import { writeFileSync } from 'node:fs'
import { basename } from 'node:path'
import { createInterface } from 'node:readline'
import { check, loadContract, rejectsUnknownFields } from './contract.mjs'
import { buildFiles } from './gbx.mjs'

process.chdir(import.meta.dir + '/..')
const read = path => readFileSync(path, 'utf8')
const list = pattern => [...new Bun.Glob(pattern).scanSync('.')].sort()
const [filter = ''] = process.argv.slice(2)
const show = process.env.SHOW
const out = 'dist/tests'
const openapi = read('openapi.yaml')
const problems = loadContract(openapi)
const contractNames = new Set(openapi.match(/\w+(?=:)/g)).add('token')
const defines = { turbo: 'TURBO', next: 'TMNEXT' }

const paint = (color, text) =>
  Bun.enableANSIColors ? `\x1b[${color}m${text}\x1b[0m` : text
const failed = []
let passed = 0

// Runs one check and prints its result right away.
function test(name, file, check, ms) {
  const time = ms ? paint(2, ` [${ms}ms]`) : ''
  try {
    check()
    passed++
    console.log(paint(32, '✓ ') + name + time)
  } catch (error) {
    failed.push(name)
    const reason = (file + '\n' + error.message).replace(/^(?=.)/gm, '    ')
    console.log(`${paint(31, '✗ ')}${name}${time}\n${reason}`)
  }
}

function buildHost() {
  const host = out + '/host'
  const source = 'tests/host.cpp'
  if (existsSync(host) && statSync(host).mtime > statSync(source).mtime) return
  const flags = name => (process.env[name] ?? '').split(' ').filter(Boolean)
  const libraries = ['-langelscript-addon', '-langelscript']
  const args = [
    ...['-std=c++20', '-O1', '-DAS_DEBIAN_LIB'],
    ...[...flags('CXXFLAGS'), source, ...flags('LDFLAGS')],
    ...[...libraries, '-o', host],
  ]
  const { error, status } = spawnSync('g++', args, { stdio: 'inherit' })
  if (error) throw error
  // The compiler has explained its errors, so stop without a stack trace.
  if (status !== 0) process.exit(1)
}

// Choose the #if branches for one game. Blank lines keep the line numbers.
function preprocess(code, define) {
  const stack = []
  return code
    .split('\n')
    .map(line => {
      const [, word, name] = line.match(/^#(if|elif|else|endif)\s*(\w*)/) ?? []
      const top = stack.at(-1)
      if (word === 'if')
        stack.push({ on: name === define, done: name === define })
      else if (word === 'endif') stack.pop()
      else if (word) {
        top.on = !top.done && (word === 'else' || name === define)
        top.done ||= top.on
      }
      const hidden = word || stack.some(s => !s.on) || /^\[Setting/.test(line)
      return hidden ? '' : line
    })
    .join('\n')
}

// A path is an AngelScript expression, so the compiler checks it. Strings that
// contain :: are AngelScript too.
function assign([path, value]) {
  const variable = path.match(/^(netread|netwrite)\.(\w+)$/)
  if (variable) return `${variable[1]}["${variable[2]}"] = "${value}";`
  if (value === null) return `@${path} = null;`
  const raw = typeof value === 'string' && value.includes('::')
  return `${path} = ${raw ? value : JSON.stringify(value)};`
}
const block = ({ call = '', set = {} }) => [
  call + ';',
  ...Object.entries(set).map(assign),
]

function compile(name, scenario, files) {
  const bytes = Object.entries(files).map(([name, data]) => {
    const digest = createHash('sha256').update(data).digest('hex')
    return `  string ${name} = decode("${data.toString('base64')}");
  Crypto::digests.set(${name}, "${digest}");`
  })
  return [
    `void ${name}()\n{`,
    ...bytes,
    '  if (Setting_BaseUrl.Length > 0) throw("Capture is on by default");',
    '  Setting_BaseUrl = "https://receiver.test/api";',
    `  for (int i = 0; i < ${scenario.cars ?? 1}; i++) Join();`,
    ...block(scenario),
    '  Main();',
    ...scenario.steps.flatMap(s => [
      `  Clock(${s.at});`,
      ...block(s),
      'Frame();',
    ]),
    // Anything still queued appears here.
    '  for (int i = 0; i < 60; i++) { Clock(frame + 1000); Frame(); }',
    '  CheckReleased();',
    '}',
  ].join('\n')
}

// A misspelled key would otherwise check nothing.
function onlyKeys(allowed, node) {
  const unknown = Object.keys(node).filter(k => !allowed.split(' ').includes(k))
  assert.ok(!unknown.length, `Unknown ${unknown} in ${JSON.stringify(node)}`)
}

// { start } is a countdown, then a start 100 ms later that opens a round.
// { repeat, every, steps } plays its steps again, every so many ms later.
const expand = steps =>
  steps.flatMap(({ start, repeat, every, steps: inner, ...step }) => {
    onlyKeys(repeat ? '' : start ? 'call set emits' : 'at call set emits', step)
    if (repeat)
      return Array.from({ length: repeat }, (_, i) =>
        expand(inner).map(s => ({ ...s, at: s.at + i * every }))
      ).flat()
    if (!start) return [step]
    const { call = '', emits = ['round_start'] } = step
    const countdown = { at: start - 100, call: 'Countdown()' }
    return [countdown, { ...step, at: start, call: 'Go(); ' + call, emits }]
  })

// { set, round_start: {…} } runs the scenario once more, with that difference.
function variants({ cases = [{}], ...scenario }) {
  onlyKeys('cars call set files steps', scenario)
  const steps = expand(scenario.steps)
  for (const [i, { at }] of steps.entries())
    assert.ok(!i || at > steps[i - 1].at, `Step ${at} is too early`)
  const types = steps.flatMap(s => s.emits ?? []).map(want => want.type ?? want)
  for (const { set, call, files, ...expected } of cases)
    for (const type of Object.keys(expected))
      assert.ok(types.includes(type), 'No step emits ' + type)
  return cases.map(({ set, call = '', files, ...expected }, i) => ({
    ...scenario,
    label: [cases[1] && '#' + (i + 1), call, JSON.stringify(set ?? files)]
      .filter(Boolean)
      .join(' '),
    call: [scenario.call, call].filter(Boolean).join('; '),
    set: { ...scenario.set, ...set },
    files: { ...scenario.files, ...files },
    steps: steps.map(step => ({
      ...step,
      emits: (step.emits ?? []).map(want => {
        const fields = typeof want === 'string' ? { type: want } : want
        return { ...fields, ...expected[fields.type] }
      }),
    })),
  }))
}

function compare(steps, outputs, files) {
  const wanted = steps.flatMap(s => s.emits.map(want => ({ at: s.at, want })))
  const seen = new Set()
  const actual = outputs.map(({ at, body, ...output }) => {
    const upload = output.url?.endsWith('/ghost')
    const id = body?.eventId ?? (upload && body.finishEventId + body.format)
    const retry = seen.has(id)
    if (id) seen.add(id)
    const token = output.headers?.Authorization
    const type = upload ? 'upload' : (body?.type ?? output.type)
    return { at, ...output, ...body, type, token, retry }
  })
  const brief = (at, type, retry) => at + ' ' + type + (retry ? ' (retry)' : '')
  assert.deepEqual(
    actual.map(o => brief(o.at, o.type, o.retry)),
    wanted.map(({ at, want }) => brief(at, want.type, want.retry))
  )
  const names = {}
  for (const [i, { at, want }] of wanted.entries()) {
    const { type, retry, file, without = [], ...fields } = want
    const where = `${at} ${type}.`
    const find = path => path.split('.').reduce((o, k) => o?.[k], actual[i])
    for (const path of without) {
      const names = path.split('.').filter(name => !/^\d+$/.test(name))
      assert.ok(
        names.every(name => contractNames.has(name)),
        'Not in the contract: ' + path
      )
      assert.equal(find(path), undefined, where + path)
    }
    for (const [path, value] of Object.entries(fields)) {
      // $name stands for a generated ID: the same one everywhere.
      const id = typeof value === 'string' && value.startsWith('$')
      if (id) names[value] ??= find(path) ?? assert.fail(where + path)
      assert.deepEqual(find(path), id ? names[value] : value, where + path)
    }
    if (file)
      assert.ok(
        files[file].equals(Buffer.from(actual[i].data, 'base64')),
        where + 'file'
      )
  }
  const ids = Object.values(names)
  assert.equal(
    new Set(ids).size,
    ids.length,
    'Shared ID: ' + Object.keys(names)
  )
}

// The fakes must not invent game fields. The catalog lists value fields only,
// and misses a few that the plugin has read in the game.
const uncatalogued = [
  /^turbo (CGameManiaPlanet|CGameCtnNetwork) /,
  /^turbo (CTrackManiaPlayer Login|CGameCtnChallenge AuthorNickName)$/,
  /^next (CGameCtnNetwork|CTrackManiaPlayerInfo|CWebServicesTaskResult) /,
  /^next (CGameScriptMapLandmark |CGameCtnChallenge AuthorNickName$)/,
]
function checkFakes(game, members) {
  const catalog = Object.fromEntries(
    JSON.parse(read(`dev/api/${game}.json`)).map(row => [row.c, row.fields])
  )
  const plain = type =>
    type
      .replace(/^MwFastBuffer<(.*)>$|^MwStridedArray<(.*)>$/, '$1$2[]')
      .replace('wstring', 'string')
      .replace('UnnamedEnum', 'uint')
  const invented = members.flatMap(([name, field, type]) => {
    const key = `${game} ${name} ${field}`
    if (!/^C[A-Z]/.test(name) || uncatalogued.some(r => r.test(key))) return []
    if (catalog[name] && type.includes('@')) return []
    const real = plain(catalog[name]?.[field] ?? 'nothing')
    return real === type ? [] : [`${key} is ${real}, not ${type}`]
  })
  assert.deepEqual(invented, [], 'tests/fakes differs from dev/api')
}

const reached = new Map()
async function play(game, files) {
  const folder = `${out}/${game}`
  rmSync(folder, { recursive: true, force: true })
  mkdirSync(folder)
  const scripts = [`tests/fakes/openplanet.as`, `tests/fakes/${game}.as`]
  const script = (name, code) => {
    scripts.push(`${folder}/${name}`)
    writeFileSync(scripts.at(-1), code)
  }
  for (const file of list('src/**/*.as'))
    script(basename(file), preprocess(read(file), defines[game]))

  const waiting = new Map()
  for (const file of files) {
    const title = `${game} ${basename(file, '.yaml')}`
    try {
      const scenario = Bun.YAML.parse(read(file))
      for (const [i, variant] of variants(scenario).entries()) {
        const files = buildFiles(variant.files)
        const name = `Scenario_${file.replace(/\W/g, '_')}_${i}`
        script(name + '.as', compile(name, variant, files))
        const label = [title, variant.label].filter(Boolean).join(' ')
        waiting.set(name, { file, files, label, steps: variant.steps })
      }
    } catch (error) {
      test(title, file, () => assert.fail(error.message))
    }
  }

  const host = spawn(out + '/host', [folder, ...scripts], {
    stdio: ['ignore', 'pipe', 'inherit'],
  })
  const closed = once(host, 'close')
  // The host plays scenarios side by side and names each one when it is done.
  for await (const line of createInterface({ input: host.stdout })) {
    const [name, ms] = line.split(' ')
    const { file, files, label, steps } = waiting.get(name)
    waiting.delete(name)
    const lines = type =>
      read(`${folder}/${name}.${type}`).split('\n').filter(Boolean)
    const judge = () => {
      if (show) console.log(lines('out').join('\n'))
      const errors = lines('err').join('\n')
      assert.ok(!errors, errors)
      for (const place of lines('lines')) reached.set(place, true)
      const outputs = lines('out').map(line => JSON.parse(line))
      compare(steps, outputs, files)
      check(problems, game, outputs)
    }
    test(label, file, judge, ms)
  }
  const [status] = await closed
  test(`${game} plugin compiles and the host finishes`, folder, () =>
    assert.ok(
      status === 0 && !waiting.size,
      `The host stopped with ${status}. ${waiting.size} scenarios did not run.`
    )
  )
  if (status !== 0) return
  const members = []
  for (const line of read(folder + '/module.txt').split('\n')) {
    const [kind, ...rest] = line.split(' ')
    if (kind === 'member') members.push(rest)
    if (kind === 'line') reached.set(rest[0], reached.get(rest[0]) ?? false)
  }
  test(`${game} fakes match the game API`, `tests/fakes/${game}.as`, () =>
    checkFakes(game, members)
  )
}

const from = performance.now()
mkdirSync(out, { recursive: true })
buildHost()
const contract = 'docs/webhook-contract.md'
test('examples that receivers copy follow the contract', contract, () => {
  const { version } = Bun.TOML.parse(read('info.toml')).meta
  for (const [, json] of read(contract).matchAll(/```json\n(.*?)```/gs)) {
    const body = JSON.parse(json.replaceAll('<version>', version))
    assert.deepEqual(problems(body.type, body), [], body.type)
    rejectsUnknownFields(problems, body.type, body)
  }
})
const games = Object.keys(defines).map(game => {
  const files = ['tests/scenarios', `tests/scenarios/${game}`]
    .flatMap(folder => list(folder + '/*.yaml'))
    .filter(file => file.includes(filter))
  return [game, files]
})
if (games.every(([, files]) => !files.length)) {
  console.log('No scenario matches ' + filter)
  process.exit(1)
}
await Promise.all(
  games.filter(([, files]) => files.length).map(game => play(...game))
)

const plugin = [...reached].filter(([p]) => !/^tests|Scenario_/.test(p))
const missed = plugin
  .filter(([, hit]) => !hit)
  .map(([place]) => place.replace(out + '/', ''))
  .sort(new Intl.Collator('en', { numeric: true }).compare)
if (show) console.log('\nNot reached:\n' + missed.join('\n'))
if (failed.length) {
  console.log(`\n${failed.length} failed:`)
  for (const name of failed) console.log(paint(31, '✗ ') + name)
  process.exitCode = 1
}
const share = Math.round(
  (100 * (plugin.length - missed.length)) / (plugin.length || 1)
)
const seconds = ((performance.now() - from) / 1000).toFixed(1)
console.log(`
${paint(32, ` ${passed} pass`)}
${paint(failed.length ? 31 : 2, ` ${failed.length} fail`)}
 ${share}% of plugin lines reached
Ran ${passed + failed.length} tests. [${seconds}s]`)
