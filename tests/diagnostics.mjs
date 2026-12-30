import assert from 'node:assert/strict'
import { test } from 'node:test'
import { once } from 'node:events'
import { request } from 'node:http'
import { connect } from 'node:net'
import {
  appendFileSync,
  mkdirSync,
  readdirSync,
  truncateSync,
  writeFileSync,
  readFileSync,
  mkdtempSync,
  rmSync,
  statSync,
  symlinkSync,
} from 'node:fs'
import { execFileSync } from 'node:child_process'
import { fileURLToPath } from 'node:url'
import { join } from 'node:path'
import { tmpdir } from 'node:os'
import { catalog, inventory, recordingCatalog } from '../dev/catalog.mjs'
import { layout, readCapture } from '../dev/selection.mjs'
import { generate } from '../dev/generate.mjs'
import { Framer, decode, MAX_FRAME } from '../dev/receiver/protocol.mjs'
import { Recorder } from '../dev/receiver/recorder.mjs'
import { Recordings } from '../dev/receiver/recordings.mjs'
import { selectNetwork, receiverUrls } from '../dev/receiver/network.mjs'
import { listen } from '../dev/receiver/server.mjs'

const root = fileURLToPath(new URL('../', import.meta.url))
const read = name => readFileSync(join(root, name), 'utf8')
const api = catalog()
test('offline inventory matches the two source files', () => {
  const html = read('docs/race-diagnostics-apis.html')
  const data = html
    .split('<script id="inventory" type="application/json">')[1]
    .split('</script>')[0]
  assert.deepEqual(JSON.parse(data), inventory())
})
function number(value, n = 4) {
  const bytes = Buffer.alloc(n)
  bytes.writeUIntLE(value, 0, n)
  return bytes
}
const word = n => number(n, 2),
  byte = n => number(n, 1)
function text(value) {
  const bytes = Buffer.from(value)
  return Buffer.concat([number(bytes.length), bytes])
}
function frame(game, mode, ...payload) {
  const packet = Buffer.concat([
    number(0),
    Buffer.from('TMW1'),
    number(api.schema),
    byte(game === 'next' ? 2 : 1),
    byte(mode),
    Buffer.from('ffffffffffffffff0807060504030201', 'hex'),
    number(3),
    ...payload,
  ])
  packet.writeUInt32LE(packet.length)
  return packet
}

function section(row, path, status = 0) {
  return [word(0), word(row.id), byte(status), text(path)]
}

function dictionary(game, event, type, label, code) {
  return frame(
    game,
    3,
    word(event.id),
    word(type.id),
    word(type.labels.indexOf(label)),
    number(code)
  )
}

function fixture(game, extra = '') {
  const find = c => api.classes.find(r => r.g === game && r.c === c)
  const car = find(game === 'next' ? 'CSmScriptPlayer' : 'CTrackManiaPlayer')
  const event = find(
    game === 'next' ? 'CSmArenaRulesEvent' : 'CTmRaceRulesEvent'
  )
  const type = event.members.find(m => m.name === 'Type')
  const label = game === 'next' ? 'OnVehicleCollision' : 'WayPoint'
  const member = name => word(car.members.find(m => m.name === name).id)
  const header = dictionary(game, event, type, label, 704)
  const position = Buffer.from('00000080010000000200c07f', 'hex')
  const nativeName = '  $fffÅ🚗\u0000e\u0301  ' + extra
  const packet = frame(
    game,
    2,
    ...section(car, 'GetApp().CurrentPlayground.Players[0]'),
    member('Name'),
    text(nativeName),
    member('DisplaySpeed'),
    number(0xffffffff),
    member('Position'),
    position,
    member('InputIsBraking'),
    byte(0),
    ...(game === 'next'
      ? [
          member('RaceWaypointTimes'),
          number(3),
          number(8),
          number(8),
          number(9),
        ]
      : []),
    ...section(event, 'Rules.PendingEvents[0]'),
    word(type.id),
    number(704),
    ...section(event, 'Rules.PendingEvents[1]'),
    word(type.id),
    number(704)
  )
  return { header, packet, position, nativeName, label, event, type }
}

for (const game of ['turbo', 'next']) {
  test(game + ' generator covers every reviewed source and member', () => {
    const readers = generate(api, game)
    assert.equal(
      read('dev/probe/' + game + '.as').replaceAll('\r\n', '\n'),
      readers,
      'Refresh the PowerShell build inputs with node dev/build.mjs --update-readers'
    )
    const sources = api.classes.filter(c => c.g === game)
    assert.ok(sources.length >= (game === 'next' ? 100 : 88))
    const names = new Set(sources.map(r => r.c))
    for (const row of sources) {
      if (row.c !== 'CGameCtnApp') {
        const start = readers.indexOf('void Read_' + row.c + '(')
        assert.notEqual(start, -1, row.c)
        const fn = readers.slice(start, readers.indexOf('\n  }', start))
        for (const field of row.members) {
          if (field.blocked)
            assert.ok(fn.includes('Skip(' + field.id + ', Unsupported)'))
          else
            assert.ok(
              fn.includes('x.' + field.name.split('(')[0]),
              row.c + '.' + field.name
            )
        }
      }
      for (const [key, [type, ...children]] of Object.entries(
        row.links ?? {}
      )) {
        const owner =
          game === 'turbo' && row.c === 'CTrackMania' && key === 'MatchSettings'
            ? 'tm'
            : 'x'
        assert.ok(readers.includes(owner + '.' + key), key)
        for (const child of children.length ? children : [type])
          assert.ok(names.has(child))
      }
    }
    assert.doesNotMatch(
      readers,
      /\.PassOn\(|\.Discard\(|\.Login\b|\.KeyName\b|\.ChatText\b|\.CharPressed\b|\.GetName\(|MLFeed::|ViewingPlayerState/
    )
    const queues = read('dev/probe/Queues.as')
    const rules =
      game === 'turbo' ? 'CTrackManiaRaceRules' : 'CSmArenaRulesMode'
    assert.ok(
      queues.includes('Queue_' + rules + '(rules, "GetApp().PlaygroundScript")')
    )
    assert.ok(readers.includes('Queue_' + rules + '(x, path, depth)'))
    assert.doesNotMatch(
      queues,
      /\.PassOn\(|\.Discard\(|\bSend\(|Read_CTrackMania\(/
    )
    for (const pattern of [
      /app\.CurrentPlayground !is queuePlayground \|\| !Local\(app\)/,
      /try \{\s+auto clientApp = net\.ClientManiaAppPlayground;[^}]+\} catch \{ Section\(ClientAppClass, source, Unreadable\);/,
      /try \{ QueueLayers\(queuePlayground\.UIConfigs\[i\], source\); \}\s+catch \{ Section\(ConfigClass, source, Unreadable\);/,
    ])
      assert.ok(pattern.test(queues), String(pattern))
    const queueCount = sources.filter(row => row.links?.PendingEvents).length
    const guarded = readers.match(
      /try \{\s+Read_\w+\(x\.PendingEvents\[i\].*\s+\} catch \{ Section\(\d+, path \+ "\.PendingEvents" \+ "\[" \+ i \+ "\]", Unreadable\);/g
    )
    assert.equal(guarded?.length, queueCount)
    const probe = read('dev/probe/Probe.as')
    const uiQueues = queues.slice(
      queues.indexOf('if (phase != Before && phase != After)')
    )
    const refresh = uiQueues.indexOf('RefreshResults(app);')
    assert.ok(
      refresh > 0 &&
        refresh < uiQueues.indexOf('Queue_CGameManiaAppPlayground(')
    )
    for (const pattern of [
      /RefreshResults\(app\);\s+ShowContext\(results/,
      /!nativeEntry\.IsPassword && !nativeEntry\.IsNewPassword/,
      /entry\.TextFormat != CGameManialinkEntry::ETextFormat::Basic/,
    ])
      assert.ok(pattern.test(probe), String(pattern))
    for (const pattern of [
      /x\.IsPassword \|\| x\.IsNewPassword \|\| !x\.IsVisible/,
      /!VisibleEntry\(x\)/,
      /x\.ControlId == ProbeNameId/,
      /results && Initials\(x\.Value\)/,
      /results && Initials\(x\.String\)/,
      /!results \|\| !x\.Visible \|\| !Initials\(x\.Value, true\)/,
      /!results \|\| !x\.IsVisible \|\| !Initials\(x\.Label, true\)/,
      /if \(\(setup \|\| results\)\) \{\s+Read_CGameManialinkPage\(x\.LocalPage/,
      /&& pageVisible\) \{\s+Read_CGameManialinkFrame\(x\.MainFrame/,
      /pageVisible && \(setup \|\| x\.Type == CGameManialinkScriptEvent/,
      /!x\.Childs\[i\]\.IsVisible\) continue;\s+\{\s+auto candidate = cast<CGamePlaygroundControlScores>/,
      /try \{ auto sourceHandler = x\.ScriptHandler;[^}]+\}\s+catch \{ pageVisible = false; \}\s+Section\(/,
      /x\.GhostNickname/,
    ])
      assert.ok(pattern.test(readers), String(pattern))
    assert.ok(probe.includes('ProbeEventName == source + "=" + name'))
    for (const source of [
      'CGameManiaAppPlaygroundScriptEvent',
      'CGameManiaAppScriptEvent',
      'CGameManialinkScriptEvent',
    ])
      assert.ok(
        readers.includes(
          `Reviewed("${source}.CustomEventType", x.CustomEventType)`
        )
      )
    assert.doesNotMatch(readers, /Reviewed\(x\./)
    assert.match(
      readers,
      game === 'next'
        ? /pageVisible = sourceHandler is null \|\| \(handler !is null && handler\.PageIsVisible\);/
        : /pageVisible = sourceHandler is null \|\| sourceHandler\.PageIsVisible;/
    )
    if (game === 'next')
      assert.match(
        readers,
        /&& pageVisible\) \{\s+\{\s+auto candidate = cast<CGameManialinkEntry>\(x\.FocusedControl\)/
      )
    for (const pattern of [
      /try \{\s+if .*&& x\.PageIsVisible\) \{\s+Read_CGameManialinkPage\(x\.Page,/g,
      /try \{\s+if \(x\.IsVisible\) \{\s+uint n = x\.UILayers\.Length;/g,
      /if \(!x\.IsVisible\) return;\s+uint n = x\.UILayers\.Length;/g,
      /catch \{ pageVisible = false; \}\s+try \{\s+uint n = x\.PendingEvents\.Length;/g,
    ])
      assert.equal(readers.match(pattern)?.length ?? 0, 2, String(pattern))
    assert.doesNotMatch(
      readers,
      /\.GhostLogin|\.GhostUrl|\.Ghost_Release|\.Replay_Save/
    )
    assert.ok(
      readers.includes(
        'path == "GetApp().' + (game === 'next' ? 'RootMap' : 'Challenge') + '"'
      )
    )
    if (game === 'turbo') {
      assert.match(readers, /x\.MedalGhosts\[i\]/)
      assert.match(readers, /x\.ChallengeGhostInfos\[i\]/)
    } else {
      assert.match(
        readers,
        /x\.IsEntityStateAvailable\) \{ [^\n]+x\.WheelsSkiddingCount/
      )
      const modules = readers
        .split('\n')
        .find(line => line.includes('x.ModuleType =='))
      assert.match(
        modules,
        /if \(!\(.*::Hud.*::ScoresTable.*::OnLayerCustomEvent/
      )
      assert.doesNotMatch(modules, /::Store|::Inventory|::Equipment/)
      assert.match(readers, /try \{\s+if \(x\.MapLoaded && !authorQueried/)
      assert.match(readers, /x\.Map_GetAuthorGhost\(GetApp\(\)\.RootMap\)/)
    }
  })
  test(
    game +
      ' keeps a transient race event and the later empty queue reads in the same sample',
    async t => {
      const { header, label, event, type } = fixture(game)
      const path = 'GetApp().PlaygroundScript.PendingEvents'
      const empty = section(event, path, 2)
      const at = (phase, time) => [
        word(0xffff),
        byte(phase),
        number(40),
        number(0),
        number(time),
        number(0),
      ]
      const packet = frame(
        game,
        2,
        ...at(1, 811),
        ...section(event, path + '[2]'),
        word(type.id),
        number(704),
        ...at(2, 812),
        ...empty,
        ...at(3, 813),
        ...empty,
        ...at(4, 814),
        ...empty,
        ...at(5, 815),
        ...empty,
        ...at(5, 825),
        ...empty,
        word(0xffff),
        byte(0),
        ...empty
      )
      packet.writeBigUInt64LE(41n, 14)
      packet.writeBigUInt64LE(829n, 22)
      const { directory, open } = await receiver(t)
      const socket = open()
      t.after(() => socket.destroy())
      await once(socket, 'connect')
      await transmit(socket, [header, packet])
      const archive = new Recordings({ directory })
      const session = await archive.open(archive.list()[0].id)
      const stored = archive.read(session, 1)
      const saved = decode(stored, session.api, session.codes, true)
      assert.equal(saved.summary.frame, '41')
      assert.equal(saved.summary.events, 1)
      assert.deepEqual(
        saved.events.map(e => [
          e.phase,
          e.frame,
          e.now,
          e.path,
          e.code,
          e.label,
        ]),
        [['BeforeScripts', '40', '811', path + '[2]', '704', label]]
      )
      assert.deepEqual(
        saved.rows.filter(r => r.status === 'empty').map(r => [r.phase, r.now]),
        [
          ['MainLoop', '812'],
          ['GameLoop', '813'],
          ['AfterScripts', '814'],
          ['SimulationStep', '815'],
          ['SimulationStep', '825'],
          ['Render', '829'],
        ]
      )
      assert.equal(packet.readInt32LE(saved.rows[0].offset), 704)
      assert.deepEqual(session.index.bookmarks(), [
        { name: 'Race event', id: 1 },
      ])
      assert.deepEqual(stored, packet)
    }
  )
  test(
    game +
      ' records initials, submissions and ghost sources without rewriting values',
    async () => {
      const cls = name => api.classes.find(r => r.g === game && r.c === name)
      const field = (row, name) => row.members.find(m => m.name === name)
      const event = cls('CGameManialinkScriptEvent')
      const type = field(event, 'Type')
      const header = dictionary(game, event, type, 'EntrySubmit', 413)
      const menu = cls('CGameManialinkEntry')
      const ghost = cls('CGameCtnGhost')
      const label = cls('CControlLabel')
      const official = game === 'turbo' ? ghost : cls('CGameGhostScript')
      const source =
        game === 'turbo'
          ? 'GetApp().CurrentPlayground.MedalGhosts[2]'
          : 'GetApp().PlaygroundScript.DataFileMgr.Map_GetAuthorGhost(GetApp().RootMap)'
      const nickname = '  $fffÅ🚗\u0000e\u0301  '
      const missing = frame(
        game,
        2,
        ...section(
          ghost,
          'GetApp().Challenge.ChallengeParameters.RaceValidateGhost',
          1
        )
      )
      const results = frame(
        game,
        4,
        ...section(menu, 'Layer.LocalPage.MainFrame.Controls[12]'),
        word(field(menu, 'Value').id),
        text('OLE'),
        ...section(label, 'Dialog.Childs[1]'),
        word(field(label, 'Label').id),
        text('O'),
        ...section(event, 'Page.ScriptHandler.PendingEvents[0]'),
        word(type.id),
        number(413),
        ...section(ghost, 'ReplayRecord.Ghosts[1]'),
        word(field(ghost, 'GhostNickname').id),
        text(nickname),
        ...section(ghost, 'Map.ChallengeParameters.RaceValidateGhost'),
        word(field(ghost, 'RaceTime').id),
        number(26051),
        ...section(official, source),
        ...(game === 'turbo'
          ? [word(field(ghost, 'GhostNickname').id), text('Gold')]
          : [word(field(official, 'Trigram').id), text('AUT')])
      )
      const { codes } = decode(header, api)
      const { rows, events } = decode(results, api, codes, true)
      assert.deepEqual(
        rows.map(r => r.value),
        [
          '"OLE"',
          '"O"',
          '413',
          JSON.stringify(nickname),
          '26051',
          game === 'turbo' ? '"Gold"' : '"AUT"',
        ]
      )
      assert.equal(rows.at(-1).path, source)
      assert.equal(events[0].label, 'EntrySubmit')
      const directory = mkdtempSync(join(tmpdir(), 'tmw-results-'))
      const options = { directory, api, reserveBytes: 0 }
      const archive = new Recorder(options)
      try {
        const id = archive.start(header, decode(header, api).summary)
        for (const packet of [missing, results, results, missing, results])
          archive.append(packet, decode(packet, api, codes).summary)
        archive.close()
        const reopened = new Recordings(options)
        const saved = await reopened.open(id)
        const names = [
          'Local results',
          'Entry text',
          'Short label',
          'EntrySubmit',
          'Validation ghost',
          game === 'turbo' ? 'Medal ghost' : 'Author ghost',
        ].sort()
        const markers = saved.index.bookmarks()
        assert.equal(markers.length, names.length * 2)
        for (const ordinal of [2, 5])
          assert.deepEqual(
            markers
              .filter(m => m.id === ordinal)
              .map(m => m.name)
              .sort(),
            names
          )
        assert.deepEqual(reopened.read(saved, 3), results)
      } finally {
        archive.close()
        rmSync(directory, { recursive: true, force: true })
      }
    }
  )
  test(
    game +
      ' replays the original inventory while keeping the live protocol strict',
    async () => {
      const previous = 0x3b5c29e8
      assert.equal(recordingCatalog(api, previous).schema, previous)
      const { header, packet, nativeName } = fixture(game)
      for (const p of [header, packet]) p.writeUInt32LE(previous, 8)
      assert.throws(() => decode(header, api), /mismatch/)
      const directory = mkdtempSync(join(tmpdir(), 'tmw-old-'))
      const replayFile = join(directory, 'old.tmw')
      try {
        appendFileSync(replayFile, Buffer.concat([header, packet]))
        const archived = new Recordings({ api, replayFile })
        const saved = await archived.open('replay')
        assert.equal(
          decode(archived.read(saved, 1), saved.api, saved.codes, true).rows[0]
            .value,
          JSON.stringify(nativeName)
        )
      } finally {
        rmSync(directory, { recursive: true, force: true })
      }
    }
  )
  test(
    game +
      ' preserves typed data, order, duplicate events and unknown enum numbers',
    () => {
      const { header, packet, nativeName, position, label } = fixture(game)
      const stream = Buffer.concat([header, packet, packet])
      const input = new Framer(),
        got = []
      for (let i = 0; i < stream.length; i++)
        input.push(stream.subarray(i, i + 1), p => got.push(p))
      assert.deepEqual(got, [header, packet, packet])
      const { codes } = decode(header, api)
      const { rows, summary, events } = decode(got[1], api, codes, true)
      assert.equal(summary.frame, '18446744073709551615')
      assert.equal(summary.dropped, 3)
      assert.equal(summary.events, 2)
      assert.deepEqual(
        rows.slice(0, 4).map(r => r.value),
        [
          JSON.stringify(nativeName),
          '4294967295',
          '[-0, 1.401298464324817e-45, NaN]',
          'false',
        ]
      )
      assert.deepEqual(
        packet.subarray(rows[2].offset, rows[2].offset + rows[2].length),
        position
      )
      if (game === 'next') assert.equal(rows[4].value, '[8, 8, 9]')
      assert.deepEqual(
        events.map(e => [e.code, e.label]),
        [
          ['704', label],
          ['704', label],
        ]
      )
      const unknown = Buffer.from(packet)
      unknown.writeInt32LE(-9, unknown.length - 4)
      const last = decode(unknown, api, codes).events.at(-1)
      assert.equal(last.code, '-9')
      assert.equal(last.label, undefined)
    }
  )
}

test('offline event lists retain repeated observations beyond the former display limit', () => {
  for (const game of ['turbo', 'next']) {
    const { header, packet, label } = fixture(game)
    const { codes } = decode(header, api)
    const repeated = frame(game, 2, ...Array(60).fill(packet.subarray(34)))
    const { events, summary } = decode(repeated, api, codes, true)
    assert.equal(summary.events, 120)
    assert.equal(events.length, 120)
    assert.ok(events.every(e => e.label === label))
  }
})

test('reject malformed messages, incompatible inventories and partial data', () => {
  const p = fixture('turbo').packet
  const f = new Framer()
  f.push(p.subarray(0, p.length - 1), () => assert.fail('incomplete frame'))
  assert.equal(f.filled, p.length - 1)
  for (const bad of [0, 33, MAX_FRAME + 1])
    assert.throws(() => new Framer().push(number(bad), () => {}), /length/)
  assert.throws(() => decode(p, { ...api, schema: api.schema + 1 }), /mismatch/)
  assert.throws(() => decode(frame('turbo', 0, byte(1)), api), /local play/)
  assert.throws(() => decode(frame('next', 2, word(0), word(0)), api), /class/)
  assert.throws(() => decode(frame('turbo', 2, word(0)), api), /Truncated/)
  const phase = (...parts) =>
    decode(frame('turbo', 2, word(0xffff), ...parts), api)
  assert.throws(() => phase(byte(0)), /Unexpected Render/)
  assert.throws(() => phase(byte(6)), /Invalid queue phase/)
  assert.throws(() => phase(byte(1), Buffer.alloc(15)), /Truncated/)
  assert.throws(() => phase(byte(1), Buffer.alloc(16)), /Missing Render/)
  assert.throws(
    () => decode(frame('next', 1, word(0xffff), byte(1)), api),
    /Invalid queue phase/
  )
})

test('production archives exclude the development build', () => {
  const tmp = mkdtempSync(join(tmpdir(), 'tm-webhooks-release-'))
  try {
    const run = (cmd, args) =>
      execFileSync(cmd, args, { cwd: root, stdio: 'pipe' })
    run(process.execPath, ['dev/build.mjs'])
    const dev = join(root, 'dist/dev/tm-webhooks.op')
    const list = run('unzip', ['-Z1', dev]).toString().split('\n')
    for (const f of ['Probe', 'Queues', 'Stream', 'next', 'turbo'])
      assert.ok(list.includes('probe/' + f + '.as'))
    assert.doesNotMatch(
      run('unzip', ['-p', dev, 'info.toml']).toString(),
      /siteid/
    )
    assert.throws(() => run('python3', ['scripts/check-release.py', dev]))
    writeFileSync(join(tmp, 'tm-webhooks-dev.op'), 'previous build')
    writeFileSync(join(tmp, 'tm-webhooks.op'), readFileSync(dev))
    run('bash', ['scripts/build-op.sh', 'all', tmp])
    assert.deepEqual(
      readdirSync(tmp).filter(n => n.endsWith('.op')),
      ['tm-webhooks.op']
    )
    assert.equal(
      readFileSync(join(tmp, 'tm-webhooks-dev.op.disabled'), 'utf8'),
      'previous build'
    )
    run('python3', ['scripts/check-release.py', join(tmp, 'tm-webhooks.op')])
  } finally {
    rmSync(tmp, { force: true, recursive: true })
  }
})

test('selects a private adapter, respecting the real subnet and explicit address', () => {
  const adapters = {
    docker0: [{ address: '172.17.0.1', netmask: '255.255.0.0' }],
    wan: [{ address: '203.0.113.2', netmask: '255.255.255.0' }],
    tailscale: [{ address: '100.90.80.70', netmask: '255.255.255.255' }],
    wifi: [{ address: '192.168.41.28', netmask: '255.255.254.0' }],
    ethernet: [{ address: '10.8.3.130', netmask: '255.255.255.128' }],
  }
  const network = selectNetwork(undefined, adapters)
  assert.equal(network.host, '192.168.41.28')
  assert.equal(network.subnet, '192.168.40.0/23')
  assert.equal(network.accepts('192.168.40.1'), true)
  for (const ip of [
    '192.168.42.3',
    '192.168.41.999',
    '127.0.0.1',
    '::1',
    '192.168.41.example',
  ])
    assert.equal(network.accepts(ip), false)
  const other = selectNetwork('10.8.3.130', adapters)
  assert.equal(other.accepts('10.8.3.127'), false)
  assert.equal(other.accepts('10.8.3.129'), true)
  assert.equal(
    selectNetwork('100.90.80.70', adapters).subnet,
    '100.90.80.70/32'
  )
  for (const addr of ['203.0.113.2', '192.168.41.99', '0.0.0.0', '::1', ''])
    assert.throws(() => selectNetwork(addr, adapters), /private IPv4/)
  const local = selectNetwork(undefined, { wan: adapters.wan })
  assert.equal(local.host, '127.0.0.1')
  assert.equal(local.accepts('127.0.0.2'), false)
})

test('prints pasteable receiver URLs with the actual listener ports', async t => {
  const { service } = await receiver(t)
  const urls = receiverUrls(service)
  assert.equal(urls.diagnostics, 'tcp://127.0.0.1:' + service.tcpPort)
  assert.equal(
    urls.webhook,
    'http://127.0.0.1:' + service.httpPort + '/webhook'
  )
  assert.equal(
    (await fetch(urls.webhook, { method: 'POST', body: '{"type":"start"}' }))
      .status,
    204
  )
  const probe = read('dev/probe/Probe.as')
  assert.match(probe, /ConfigureReceiver\(ProbeReceiverUrl\)/)
  const sender = read('dev/probe/Stream.as')
  assert.ok(sender.includes('client.Connect(receiverHost, ReceiverPort)'))
  assert.ok(sender.includes('ReceiverPort = 8765'))
})

test('both games keep queue observations and complete samples during socket backpressure', () => {
  const sender = read('dev/probe/Stream.as')
  const probe = read('dev/probe/Probe.as')
  assert.doesNotMatch(read('dev/probe/Queues.as'), /inFlight/)
  assert.ok(sender.includes('pending.Length == 0 && n <= MaxBytes - inFlight'))
  assert.ok(
    sender.includes(
      'pending.Length < MaxPendingFrames && n <= MaxPendingBytes - pendingBytes'
    )
  )
  assert.ok(sender.includes('pending.InsertLast(body)'))
  assert.match(
    sender,
    /if \(!WritePacket\(pending\[0\]\)\) return false;\s+pendingBytes -= n;\s+pending.RemoveAt\(0\);/
  )
  assert.match(
    probe,
    /if \(RaceProbe::draining\) RaceProbe::FinishWrites\(\);\s+else RaceProbe::Tick\(\);/
  )
  assert.ok(probe.includes('if (pending.Length == 0 && inFlight == 0) Stop()'))
})

async function transmit(socket, packets) {
  const bytes = Buffer.concat(packets.map(p => p.subarray(0, 4)))
  const ack = new Promise((resolve, reject) => {
    let n = 0
    function receive(chunk) {
      if (!chunk.equals(bytes.subarray(n, n + chunk.length)))
        reject(new Error('Invalid acknowledgement'))
      n += chunk.length
      if (n >= bytes.length) {
        socket.off('data', receive)
        resolve()
      }
    }
    socket.on('data', receive)
  })
  socket.write(Buffer.concat(packets))
  await ack
}

async function receiver(t, options = {}) {
  const directory = mkdtempSync(join(tmpdir(), 'tmw-recorder-'))
  const errors = []
  const captureFile = join(directory, 'capture.json')
  const configure = config => writeFileSync(captureFile, JSON.stringify(config))
  configure({ include: ['*'], exclude: [] })
  const service = await listen({
    captureFile,
    api,
    recordingDirectory: directory,
    reserveBytes: 0,
    tcpPort: 0,
    httpPort: 0,
    reportError: (...args) => errors.push(args.join(' ')),
    ...options,
  })
  t.after(() => {
    service.close()
    rmSync(directory, { recursive: true, force: true })
  })
  const open = localAddress =>
    connect({ host: service.host, port: service.tcpPort, localAddress })
  function send(path, body, { localAddress, headers } = {}) {
    return new Promise((resolve, reject) => {
      const req = request(
        {
          host: service.host,
          port: service.httpPort,
          path,
          localAddress,
          headers,
          method: body === undefined ? 'GET' : 'POST',
          agent: false,
        },
        res => {
          res.resume()
          res.once('end', () => resolve(res.statusCode))
        }
      )
      req.on('error', reject)
      req.end(body)
    })
  }
  const receipts = () =>
    readFileSync(join(directory, 'receipts.jsonl'), 'utf8')
      .trim()
      .split('\n')
      .map(line => JSON.parse(line))
  return {
    directory,
    service,
    open,
    send,
    receipts,
    errors,
    configure,
    captureFile,
  }
}

test('new numeric bindings retain their widths in live and offline decoding', () => {
  const values = [
    ['int8', '80', '-128'],
    ['int16', '0180', '-32767'],
    ['int64', '0100000000000080', '-9223372036854775807'],
    ['uint64', 'ffffffffffffffff', '18446744073709551615'],
    ['double', '000000000000f4bf', '-1.25'],
  ]
  for (const game of ['turbo', 'next']) {
    const rows = inventory()
    const source = rows.find(r => r.g === game)
    for (const [type] of values) source.fields['Extra_' + type] = type
    const extended = catalog(rows)
    const row = extended.classes.find(r => r.g === game)
    const src = generate(extended, game)
    const fields = values.flatMap(([type, hex]) => {
      const member = row.members.find(m => m.name === 'Extra_' + type)
      assert.ok(src.includes('body.Write(' + type + '(x.' + member.name + '))'))
      return [word(member.id), Buffer.from(hex, 'hex')]
    })
    const packet = frame(game, 2, ...section(row, 'Player'), ...fields)
    packet.writeUInt32LE(extended.schema, 8)
    assert.equal(decode(packet, extended).summary.fields, values.length)
    const decoded = decode(packet, extended, {}, true).rows
    assert.deepEqual(
      decoded.map(r => r.value),
      values.map(v => v[2])
    )
    assert.deepEqual(
      decoded.map(r =>
        packet.subarray(r.offset, r.offset + r.length).toString('hex')
      ),
      values.map(v => v[1])
    )
  }
})

test('adding reviewed fields preserves both early recording dictionaries', () => {
  const rows = inventory()
  rows[0].fields.ExampleValue = 'float'
  rows[44].fields.ExampleValue = 'float' // class with an existing method
  const extended = catalog(rows)
  for (const hash of [0x3b5c29e8, 0x0f053d2a])
    assert.equal(recordingCatalog(extended, hash).schema, hash)
})

test('capture config validates both games and exclusions win', async t => {
  const { captureFile, configure } = await receiver(t)
  const readSelection = () => readCapture(api, captureFile)
  for (const config of [
    { include: ['*.Positon'] },
    { exclude: ['Bad.*'] },
    { include: ['*.'] },
    { include: [] },
    { exclude: ['*'] },
    { include: '*' },
    { exlude: [] },
    { include: ['*.Name|Login'] },
    null,
  ]) {
    configure(config)
    assert.throws(readSelection)
  }
  configure({
    include: ['*.Position', '*.Damage*', 'CTrackManiaPlayer.*'],
    exclude: ['*.Name', '*.EngineRpm'],
  })
  const select = readSelection()
  for (const game of ['turbo', 'next']) {
    const { allowed } = select(game)
    for (const r of api.classes.filter(r => r.g === game))
      for (const m of r.members)
        assert.equal(
          !!allowed[r.id][m.id],
          (m.name === 'Position' ||
            m.name.startsWith('Damage') ||
            r.c === 'CTrackManiaPlayer') &&
            !['Name', 'EngineRpm'].includes(m.name)
        )
  }
})

async function negotiate(socket, game) {
  const { words } = layout(api, game)
  const hello = frame(game, 5)
  const pieces = []
  const reply = new Promise((resolve, reject) => {
    let remaining = 16 + 4 * words
    function receive(chunk) {
      pieces.push(chunk)
      remaining -= chunk.length
      if (remaining > 0) return
      socket.off('data', receive)
      socket.off('close', closed)
      resolve(Buffer.concat(pieces))
    }
    function closed() {
      reject(new Error('Connection closed during selection'))
    }
    socket.once('close', closed)
    socket.on('data', receive)
  })
  socket.write(hello.subarray(0, 7))
  socket.write(hello.subarray(7))
  const buf = await reply
  assert.equal(buf.toString('latin1', 0, 4), 'SEL1')
  assert.equal(buf.readUInt32LE(4), api.schema)
  assert.equal(buf.readUInt32LE(8), hello[12])
  assert.equal(buf.readUInt32LE(12), words)
  return bit => !!(buf[16 + (bit >> 3)] & (1 << (bit & 7)))
}

for (const game of ['turbo', 'next']) {
  test(
    game +
      ' negotiates once, reloads on reconnect and saves exact filtered packets',
    async t => {
      const { open, configure, directory, errors } = await receiver(t)
      const { rows } = layout(api, game)
      const car = rows.get(
        game === 'turbo' ? 'CTrackManiaPlayer' : 'CSmScriptPlayer'
      )
      const only = { include: [car.c + '.Position'] }
      configure(only)
      const socket = open()
      const enabled = await negotiate(socket, game)
      const position = car.members.find(m => m.name === 'Position')
      assert.ok(enabled(position.slot))
      assert.ok(enabled(car.id))
      assert.ok(enabled(rows.get('CTrackMania').visit))
      assert.ok(!enabled(rows.get('CGameCtnBlock').visit))
      assert.ok(!enabled(car.members.find(m => m.name === 'Name').slot))
      const generated = generate(api, game)
      assert.ok(
        generated.includes(
          'if (selected[' + position.slot + ']) { mark = body.GetPosition();'
        )
      )
      configure({ include: ['*'] })
      const raw = Buffer.from('00000080010000000200c07f', 'hex')
      const header = frame(game, 3)
      const sample = frame(
        game,
        2,
        ...section(car, 'Player'),
        word(position.id),
        raw
      )
      await transmit(socket, [header, sample])
      socket.end()
      await once(socket, 'close')
      const reader = new Recordings({ directory })
      const [{ id }] = reader.list()
      const session = await reader.open(id)
      assert.equal(session.partial, false)
      assert.deepEqual(session.metadata.capture, {
        ...only,
        exclude: [],
        count: 1,
      })
      assert.deepEqual(
        readFileSync(session.item.path),
        Buffer.concat([header, sample])
      )
      assert.deepEqual(reader.read(session, 1).subarray(-12), raw)
      const next = open()
      const all = await negotiate(next, game)
      for (const row of rows.values())
        for (const m of row.members) assert.ok(all(m.slot))
      const packet = fixture(game)
      await transmit(next, [packet.header, packet.packet])
      next.end()
      await once(next, 'close')
      assert.deepEqual(errors, [])
    }
  )
}

test('the receiver refuses unselected values, legacy filtered streams and stale or invalid requests', async t => {
  const { open, configure, errors, send } = await receiver(t)
  const game = 'turbo'
  const { header, packet } = fixture(game)
  configure({ include: ['*.Position'] })
  const socket = open()
  await negotiate(socket, game)
  await transmit(socket, [frame(game, 3)])
  async function refuse(conn, bytes, reason) {
    const closed = once(conn, 'close')
    conn.write(bytes)
    await closed
    assert.match(errors.at(-1), reason)
  }
  await refuse(socket, packet, /Unselected/)
  const filtered = open()
  await negotiate(filtered, game)
  await refuse(filtered, header, /Unselected/)
  await refuse(open(), header, /Rebuild/)
  const stale = frame(game, 5)
  stale.writeUInt32LE(api.schema + 1, 8)
  await refuse(open(), stale, /inventory mismatch/)
  configure({ include: ['CSmScriptPlayer.Position'] })
  await refuse(open(), frame(game, 5), /No fields selected/)
  configure({ exclude: ['*.Misspelled'] })
  await refuse(open(), frame(game, 5), /Misspelled/)
  assert.equal(await send('/webhook', '{"type":"finish"}'), 204)
})

test('receiver allows only submissions from the LAN and the extra sender', async t => {
  const sender = '127.0.0.2',
    other = '127.0.0.3'
  await assert.rejects(listen({ sender: '127.0.0.0/8' }), /single IPv4/)
  const { open, send, receipts, directory } = await receiver(t, { sender })
  await once(open(other), 'close')
  const socket = open(sender)
  await once(socket, 'connect')
  const { header, packet } = fixture('turbo')
  await transmit(socket, [header, packet])
  await once(open(sender), 'close')
  for (const path of [
    '/',
    '/status',
    '/inventory',
    '/recordings',
    '/capture',
    '/webhook/1',
    '/frame/1',
    '/raw/1',
    '/recordings/test/raw/1',
  ]) {
    assert.equal(await send(path), 404)
    assert.equal(await send(path, undefined, { localAddress: sender }), 404)
  }
  assert.equal(await send('/webhook'), 405)
  const body = JSON.stringify({ type: 'finish', source: { game: 'turbo' } })
  assert.equal(await send('/other', body), 404)
  assert.equal(await send('/webhook', body, { localAddress: other }), 403)
  for (const headers of [
    { Host: 'outside.invalid' },
    { Origin: 'https://outside.invalid' },
  ])
    assert.equal(
      await send('/webhook', body, { headers, localAddress: sender }),
      403
    )
  assert.equal(await send('/webhook', '{'), 400)
  assert.equal(await send('/webhook', '{}'), 400)
  assert.equal(await send('/webhook', Buffer.alloc(256 * 1024 + 1)), 413)
  assert.equal(await send('/webhook', body), 204) // A different approved sender.
  assert.equal(await send('/webhook', body, { localAddress: sender }), 204)
  const [unrelated, related] = receipts()
  assert.equal(receipts().length, 2)
  assert.equal(unrelated.recordingId, undefined)
  assert.equal(related.recordingId, new Recordings({ directory }).list()[0].id)
  assert.equal(related.sample, 1)
  socket.destroy()
})

for (const game of ['turbo', 'next']) {
  test(
    game +
      ' writes exact packets and indexed samples across disconnects and partial writes',
    async t => {
      const { directory, open, errors, service } = await receiver(t)
      const { header, packet } = fixture(
        game,
        'x'.repeat(game === 'turbo' ? 32768 : 0)
      )
      const count = 1250
      const sample = n => {
        const p = Buffer.from(packet)
        p.writeBigUInt64LE(BigInt(n + 9000), 14)
        p.writeBigUInt64LE(BigInt(n * 16), 22)
        p.writeUInt32LE(3 + Math.floor(n / 100), 30)
        return p
      }
      const socket = open()
      await once(socket, 'connect')
      const ack = once(socket, 'data')
      socket.write(header.subarray(0, 7))
      socket.write(header.subarray(7))
      assert.deepEqual((await ack)[0], header.subarray(0, 4))
      for (let i = 1; i <= count; i += 100) {
        await transmit(
          socket,
          Array.from({ length: Math.min(100, count - i + 1) }, (_, j) =>
            sample(i + j)
          )
        )
      }
      const reader = new Recordings({ directory })
      const [{ id, size }] = reader.list()
      const file = join(directory, id + '.tmw')
      assert.equal(size, header.length + packet.length * count)
      assert.equal(statSync(file + '.idx').size, 32 * count)
      assert.equal((await reader.open(id)).metadata.stopped, null)
      const closed = once(socket, 'close')
      socket.end(packet.subarray(0, 19))
      await closed

      const other = open()
      await once(other, 'connect')
      await transmit(other, [header, packet])
      service.close()
      const offline = new Recordings({ directory })
      assert.equal(offline.list().length, 2)
      assert.equal(readdirSync(join(directory, 'catalogs')).length, 1)
      const session = await offline.open(id)
      assert.equal(session.index.count, count)
      assert.equal(session.index.at(1).frame, '9001')
      assert.equal(session.index.at(count).frame, String(count + 9000))
      assert.equal(offline.read(session, 0), null)
      assert.equal(session.partial, true)
      assert.match(errors.join(' '), /partial frame/)
      const m = session.metadata
      assert.equal(m.game, game)
      assert.equal(m.schema, api.schema)
      assert.equal(m.samples, count)
      assert.equal(m.droppedAtStart, 3)
      assert.equal(m.dropped, 15)
      assert.equal(m.bytes, size)
      assert.ok(m.stopped >= m.started)
      assert.match(m.error, /partial frame/)
      const next = await offline.open(offline.list().find(r => r.id !== id).id)
      assert.equal(next.partial, false)
      assert.equal(next.metadata.error, null)
      assert.equal(next.metadata.samples, 1)
      // A legacy index omitted the event seen only at Render.
      const marks = [{ name: 'Race event', id: 1 }]
      assert.deepEqual(next.index.bookmarks(), marks)
      const indexPath = next.item.path + '.idx'
      const legacy = readFileSync(indexPath)
      legacy[30] = 0
      writeFileSync(indexPath, legacy)
      const rebuilt = await offline.open(next.item.id, { rebuildIndex: true })
      assert.deepEqual(rebuilt.index.bookmarks(), marks)
      assert.deepEqual(readFileSync(indexPath), legacy)
      assert.deepEqual(offline.read(rebuilt, 1), packet)
      for (const path of [
        file,
        file + '.idx',
        file + '.json',
        join(directory, 'catalogs', api.schema + '.json'),
      ])
        assert.equal(statSync(path).mode & 0o077, 0)
      const entire = readFileSync(file)
      assert.deepEqual(entire.subarray(0, header.length), header)
      for (let i = 1; i <= count; i++) {
        const start = header.length + (i - 1) * packet.length
        assert.ok(
          entire.subarray(start, start + packet.length).equals(sample(i))
        )
      }
      for (const i of [1, 601, 1024, 1025, count])
        assert.deepEqual(offline.read(session, i), sample(i))

      // Rebuild from a short index and a torn .tmw without editing either file.
      truncateSync(file + '.idx', 32 * 1024 + 7)
      appendFileSync(file, packet.subarray(0, 7))
      const replay = new Recordings({ replayFile: file })
      const reopened = await replay.open('replay')
      assert.equal(reopened.index.count, count)
      assert.equal(reopened.partial, true)
      assert.deepEqual(replay.read(reopened, count), sample(count))
      assert.equal(statSync(file).size, size + 7)
      assert.equal(statSync(file + '.idx').size, 32 * 1024 + 7)
      const catalogPath = join(directory, 'catalogs', api.schema + '.json')
      const stored = JSON.parse(readFileSync(catalogPath))
      stored.classes[0].members[0].name = 'unexpected'
      writeFileSync(catalogPath, JSON.stringify(stored))
      await assert.rejects(offline.open(id), /catalog mismatch/)
    }
  )

  test(
    game +
      ' persists every webhook delivery byte for byte, even without a matching stream',
    async t => {
      const { directory, open, send, receipts } = await receiver(t)
      const events = JSON.parse(
        read(
          'tests/fixtures/' +
            (game === 'turbo' ? 'events' : 'events.next') +
            '.json'
        )
      )
      const bytes = Buffer.from(
        '  ' + JSON.stringify({ ...events[0], note: 'Å🚗' }, null, 2) + '\r\n'
      )
      const post = body =>
        send('/webhook', body, {
          headers: { Authorization: 'Bearer unrecorded-test-token' },
        })
      assert.equal(await post(bytes), 204)
      const { header, packet } = fixture(game)
      const socket = open()
      await once(socket, 'connect')
      await transmit(socket, [header])
      assert.equal(await post(bytes), 204)
      await transmit(socket, [packet, packet])
      const [{ id }] = new Recordings({ directory }).list()
      for (const hook of events)
        assert.equal(await post(JSON.stringify(hook)), 204)
      const other = game === 'turbo' ? 'next' : 'turbo'
      assert.equal(
        await post(JSON.stringify({ type: 'start', source: { game: other } })),
        204
      )
      const duplicates = await Promise.all(
        Array.from({ length: 42 }, () => post(bytes))
      )
      assert.ok(duplicates.every(status => status === 204))
      const closed = once(socket, 'close')
      socket.end()
      await closed
      appendFileSync(join(directory, 'receipts.jsonl'), '{"file":"torn')
      assert.equal(await post(bytes), 204)
      const rows = receipts()
      assert.equal(rows.length, 46 + events.length)
      assert.equal(new Set(rows.map(r => r.file)).size, rows.length)
      assert.equal(rows[0].recordingId, undefined)
      assert.equal(rows[1].recordingId, id)
      assert.equal(rows[1].sample, undefined)
      assert.equal(rows[events.length + 2].recordingId, undefined)
      assert.equal(rows.at(-1).recordingId, undefined)
      assert.equal(statSync(join(directory, 'receipts.jsonl')).mode & 0o077, 0)
      for (const [i, row] of rows.entries()) {
        assert.match(row.file, /^hooks\/\d+-[a-f0-9-]+\.json$/)
        assert.ok(Number.isSafeInteger(row.received))
        const path = join(directory, row.file)
        assert.equal(statSync(path).mode & 0o077, 0)
        if (i < 2 || i > events.length + 2)
          assert.deepEqual(readFileSync(path), bytes)
        if (i >= 2 && i < rows.length - 1 && i !== events.length + 2) {
          assert.equal(row.recordingId, id)
          assert.equal(row.sample, 2)
        }
      }
      assert.doesNotMatch(JSON.stringify(rows), /unrecorded-test-token/)
    }
  )
}

test('failed storage refuses acknowledgements and returns retryable webhook errors', async t => {
  const { open, send, errors, directory } = await receiver(t, {
    reserveBytes: Infinity,
  })
  const socket = open()
  await once(socket, 'connect')
  const bytes = []
  socket.on('data', buf => bytes.push(buf))
  const closed = once(socket, 'close')
  socket.write(fixture('turbo').header)
  await closed
  assert.equal(bytes.length, 0)
  assert.equal(await send('/webhook', '{"type":"start"}'), 503)
  assert.equal(new Recordings({ directory }).list().length, 0)
  assert.deepEqual(readdirSync(join(directory, 'hooks')), [])
  assert.match(errors.join(' '), /reserve/)
})

test('failed receipt writes do not acknowledge the body or end the game stream', async t => {
  const { open, send, errors, directory } = await receiver(t)
  const socket = open()
  await once(socket, 'connect')
  const { header, packet } = fixture('next')
  await transmit(socket, [header])
  mkdirSync(join(directory, 'receipts.jsonl'))
  assert.equal(await send('/webhook', '{"type":"start"}'), 503)
  assert.match(errors.join(' '), /Webhook recording failed/)
  assert.deepEqual(readdirSync(join(directory, 'hooks')), [])
  await transmit(socket, [packet])
  socket.destroy()
})

test('standalone old captures recover exact packets and legacy markers without a schema snapshot', async t => {
  const directory = mkdtempSync(join(tmpdir(), 'tmw-legacy-'))
  t.after(() => rmSync(directory, { recursive: true, force: true }))
  const id = 'turbo-1798485795800-clip'
  const file = join(directory, id + '.tmw')
  const { header, packet } = fixture('turbo')
  writeFileSync(file, Buffer.concat([header, packet, packet.subarray(0, 19)]))
  writeFileSync(file + '.marks', '{"name":"finish","id":1}\n{"name"')
  const reader = new Recordings({ directory, api })
  const session = await reader.open(id)
  assert.equal(session.metadata, null)
  assert.equal(session.partial, true)
  assert.deepEqual(session.markers, [{ name: 'finish', id: 1 }])
  assert.deepEqual(reader.read(session, 1), packet)

  const replayFile = join(directory, 'turbo-1798485795801-clip.tmw')
  symlinkSync(file, replayFile)
  assert.equal(new Recordings({ directory, api }).list().length, 1)
  const linked = new Recordings({ replayFile, api })
  const replay = await linked.open('replay')
  assert.deepEqual(replay.markers, session.markers)
  assert.deepEqual(linked.read(replay, 1), packet)
})
