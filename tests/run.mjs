// Plays the scenarios that README.md describes.
import assert from 'node:assert/strict'
import { spawnSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { existsSync, mkdirSync, readFileSync, rmSync, statSync } from 'node:fs'
import { writeFileSync } from 'node:fs'
import { basename } from 'node:path'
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

// A compiler explains its own errors, so stop without a stack trace.
function run(command, args) {
  const { error, status } = spawnSync(command, args, { stdio: 'inherit' })
  if (error) throw error
  if (status !== 0) process.exit(1)
}

function buildHost() {
  const host = out + '/host'
  const source = 'tests/host.cpp'
  if (existsSync(host) && statSync(host).mtime > statSync(source).mtime) return
  const flags = name => (process.env[name] ?? '').split(' ').filter(Boolean)
  const libraries = ['-langelscript-addon', '-langelscript']
  run('g++', [
    ...['-std=c++20', '-O1', '-DAS_DEBIAN_LIB'],
    ...[...flags('CXXFLAGS'), source, ...flags('LDFLAGS')],
    ...[...libraries, '-o', host],
  ])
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
    '  for (int i = 0; i < 120; i++) { Clock(frame + 500); Frame(); }',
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
  return cases.map(({ set, call = '', files, ...expected }) => ({
    ...scenario,
    label: [call, JSON.stringify(set ?? files)].filter(Boolean).join(' '),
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
function play(game, files, sources) {
  const folder = `${out}/${game}`
  const scenarios = files.flatMap(file => {
    try {
      const scenario = Bun.YAML.parse(read(file))
      return variants(scenario).map((variant, i) => {
        const files = buildFiles(variant.files)
        const name = `Scenario_${file.replace(/\W/g, '_')}_${i}`
        const script = `${folder}/${name}.as`
        writeFileSync(script, compile(name, variant, files))
        return { file, files, script, variant, path: `${folder}/${name}` }
      })
    } catch (error) {
      error.message = `${file}: ${error.message}`
      throw error
    }
  })
  const scripts = scenarios.map(s => s.script)
  run(out + '/host', [folder, ...sources, ...scripts])
  for (const { file, files, variant, path } of scenarios) {
    try {
      const outputs = read(path + '.out')
        .split('\n')
        .filter(Boolean)
      if (show) console.log(file + '\n' + outputs.join('\n'))
      assert.equal(read(path + '.err'), '')
      const parsed = outputs.map(line => JSON.parse(line))
      compare(variant.steps, parsed, files)
      check(problems, game, parsed)
    } catch (error) {
      process.exitCode = 1
      console.log(`FAIL ${game} ${file}\n${variant.label}\n${error.message}`)
    }
  }
  const report = scenarios
    .flatMap(({ path }) => read(path + '.txt').split('\n'))
    .map(line => line.split(' '))
  for (const [kind, place, ran] of report)
    if (kind === 'line' && !/^tests|Scenario_/.test(place))
      reached.set(place, reached.get(place) || ran === '1')
  checkFakes(
    game,
    report.filter(r => r[0] === 'member').map(r => r.slice(1))
  )
  return scenarios.length
}

// The examples that receivers copy must follow the contract too.
const { version } = Bun.TOML.parse(read('info.toml')).meta
const examples = read('docs/webhook-contract.md').matchAll(
  /```json\n(.*?)```/gs
)
for (const [, json] of examples) {
  const body = JSON.parse(json.replaceAll('<version>', version))
  assert.deepEqual(problems(body.type, body), [], 'docs: ' + body.type)
  rejectsUnknownFields(problems, body.type, body)
}

mkdirSync(out, { recursive: true })
buildHost()
let count = 0
for (const [game, define] of Object.entries(defines)) {
  rmSync(`${out}/${game}`, { recursive: true, force: true })
  mkdirSync(`${out}/${game}`)
  const sources = [`tests/fakes/openplanet.as`, `tests/fakes/${game}.as`]
  for (const file of list('src/**/*.as')) {
    sources.push(`${out}/${game}/${basename(file)}`)
    writeFileSync(sources.at(-1), preprocess(read(file), define))
  }
  const files = ['tests/scenarios', `tests/scenarios/${game}`]
    .flatMap(folder => list(folder + '/*.yaml'))
    .filter(file => file.includes(filter))
  if (files.length) count += play(game, files, sources)
}
assert.ok(count, 'No scenario matches ' + filter)
const missed = [...reached]
  .filter(([, hit]) => !hit)
  .map(([place]) => place.replace(out + '/', ''))
  .sort(new Intl.Collator('en', { numeric: true }).compare)
if (show) console.log('Not reached:\n' + missed.join('\n'))
const share = Math.round(100 * (1 - missed.length / reached.size))
console.log(
  `Played ${count} scenarios. They reached ${share}% of plugin lines.`
)
