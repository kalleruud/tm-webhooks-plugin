import assert from 'node:assert/strict'
import { test } from 'node:test'
import { once } from 'node:events'
import { request } from 'node:http'
import { connect } from 'node:net'
import {
  appendFileSync,
  readFileSync,
  mkdtempSync,
  rmSync,
  statSync,
} from 'node:fs'
import { execFileSync } from 'node:child_process'
import { fileURLToPath } from 'node:url'
import { join } from 'node:path'
import { tmpdir } from 'node:os'
import { catalog, recordingCatalog } from '../dev/catalog.mjs'
import { generate } from '../dev/generate.mjs'
import { Framer, decode, MAX_FRAME } from '../dev/receiver/protocol.mjs'
import { Recordings } from '../dev/receiver/recordings.mjs'
import { isLanClient, lanHost, listen } from '../dev/receiver/server.mjs'

const root = fileURLToPath(new URL('../', import.meta.url))
const read = name => readFileSync(join(root, name), 'utf8')
const inventory = read('docs/race-diagnostics-apis.html')
const api = catalog(inventory)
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

function fixture(game, extra = '') {
  const find = c => api.classes.find(r => r.g === game && r.c === c)
  const car = find(game === 'next' ? 'CSmScriptPlayer' : 'CTrackManiaPlayer')
  const event = find(
    game === 'next' ? 'CSmArenaRulesEvent' : 'CTmRaceRulesEvent'
  )
  const type = event.members.find(m => m.name === 'Type')
  const label = game === 'next' ? 'OnVehicleCollision' : 'WayPoint'
  const member = name => word(car.members.find(m => m.name === name).id)
  const section = (row, path) => [word(0), word(row.id), byte(0), text(path)]
  const header = frame(
    game,
    3,
    word(event.id),
    word(type.id),
    word(type.labels.indexOf(label)),
    number(704)
  )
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
  return { header, packet, position, nativeName, label }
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
    assert.equal(sources.length, game === 'next' ? 100 : 88)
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
    assert.match(
      queues,
      /app\.CurrentPlayground !is queuePlayground \|\| !Local\(app\)/
    )
    const probe = read('dev/probe/Probe.as')
    assert.match(
      readers,
      /x\.IsPassword \|\| x\.IsNewPassword \|\| !x\.IsVisible/
    )
    assert.match(readers, /!VisibleEntry\(x\)/)
    assert.match(
      probe,
      /!nativeEntry\.IsPassword && !nativeEntry\.IsNewPassword/
    )
    assert.match(readers, /x\.ControlId == ProbeNameId/)
    assert.match(readers, /Reviewed\(x\.PlaygroundScriptEventType\)/)
    assert.match(
      probe,
      /entry\.TextFormat != CGameManialinkEntry::ETextFormat::Basic/
    )
    assert.match(readers, /results && Initials\(x\.Value\)/)
    assert.match(readers, /results && Initials\(x\.String\)/)
    assert.match(
      readers,
      /!results \|\| !x\.Visible \|\| !Initials\(x\.Value, true\)/
    )
    assert.match(
      readers,
      /!results \|\| !x\.IsVisible \|\| !Initials\(x\.Label, true\)/
    )
    assert.match(
      readers,
      /if \(\(setup \|\| results\)\) \{ try \{\s+Read_CGameManialinkPage\(x\.LocalPage/
    )
    assert.match(readers, /x\.GhostNickname/)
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
      assert.match(readers, /x\.MapLoaded && !authorQueried/)
      assert.match(readers, /x\.Map_GetAuthorGhost\(GetApp\(\)\.RootMap\)/)
    }
  })
  test(
    game +
      ' keeps a transient race event and the later empty queue reads in the same sample',
    async () => {
      const { header, label } = fixture(game)
      const cls = api.classes.find(
        r =>
          r.g === game &&
          r.c ===
            (game === 'turbo' ? 'CTmRaceRulesEvent' : 'CSmArenaRulesEvent')
      )
      const type = cls.members.find(m => m.name === 'Type')
      const path = 'GetApp().PlaygroundScript.PendingEvents'
      const empty = [word(0), word(cls.id), byte(2), text(path)]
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
        word(0),
        word(cls.id),
        byte(0),
        text(path + '[2]'),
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
      const dir = mkdtempSync(join(tmpdir(), 'tmw-timing-'))
      const service = await listen({
        api,
        inventory,
        page: 'test',
        recordingDirectory: dir,
        reserveBytes: 0,
        httpPort: 0,
        tcpPort: 0,
      })
      const socket = connect(service.tcpPort, service.host)
      const url = 'http://127.0.0.1:' + service.httpPort
      const get = async path => (await fetch(url + path)).json()
      try {
        await once(socket, 'connect')
        await transmit(socket, [header, packet])
        const live = await get('/status')
        const base = '/recordings/' + live.recording.id
        const saved = await get(base + '/frame/1')
        assert.equal(saved.summary.frame, '41')
        assert.equal(saved.summary.events, 1)
        for (const view of [live, saved]) {
          assert.deepEqual(
            view.events.map(e => [
              e.phase,
              e.frame,
              e.now,
              e.path,
              e.code,
              e.label,
            ]),
            [['BeforeScripts', '40', '811', path + '[2]', '704', label]]
          )
        }
        assert.deepEqual(
          saved.rows
            .filter(r => r.status === 'empty')
            .map(r => [r.phase, r.now]),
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
        assert.deepEqual((await get(base)).markers, [
          { name: 'Race event', id: 1 },
        ])
        assert.deepEqual(
          Buffer.from(await (await fetch(url + base + '/raw/1')).arrayBuffer()),
          packet
        )
      } finally {
        socket.destroy()
        service.close()
        rmSync(dir, { recursive: true, force: true })
      }
    }
  )
  test(
    game +
      ' records initials, submissions and ghost sources without rewriting values',
    async () => {
      const cls = name => api.classes.find(r => r.g === game && r.c === name)
      const field = (c, name) => cls(c).members.find(m => m.name === name)
      const section = (c, path, status = 0) => [
        word(0),
        word(cls(c).id),
        byte(status),
        text(path),
      ]
      const event = 'CGameManialinkScriptEvent',
        type = field(event, 'Type')
      const header = frame(
        game,
        3,
        word(cls(event).id),
        word(type.id),
        word(type.labels.indexOf('EntrySubmit')),
        number(413)
      )
      const menu = 'CGameManialinkEntry',
        ghost = 'CGameCtnGhost'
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
        ...section('CControlLabel', 'Dialog.Childs[1]'),
        word(field('CControlLabel', 'Label').id),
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
        ...section(game === 'turbo' ? ghost : 'CGameGhostScript', source),
        ...(game === 'turbo'
          ? [word(field(ghost, 'GhostNickname').id), text('Gold')]
          : [word(field('CGameGhostScript', 'Trigram').id), text('AUT')])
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
      const archive = new Recordings(options)
      try {
        archive.start(header, game, codes)
        const { id } = archive.active.item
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
    const dev = join(root, 'dist/dev/tm-webhooks-dev.op')
    const list = run('unzip', ['-Z1', dev]).toString().split('\n')
    for (const f of ['Probe', 'Queues', 'Stream', 'next', 'turbo'])
      assert.ok(list.includes('probe/' + f + '.as'))
    assert.doesNotMatch(
      run('unzip', ['-p', dev, 'info.toml']).toString(),
      /siteid/
    )
    assert.throws(() => run('python3', ['scripts/check-release.py', dev]))
    run('bash', ['scripts/build-op.sh', 'all', tmp])
    run('python3', ['scripts/check-release.py', join(tmp, 'tm-webhooks.op')])
  } finally {
    rmSync(tmp, { force: true, recursive: true })
  }
})

test('development sender targets the LAN receiver and its subnet is recognized', () => {
  const sender = read('dev/probe/Stream.as')
  assert.ok(sender.includes('ReceiverHost = "' + lanHost + '"'))
  assert.ok(sender.includes('ReceiverPort = 8765'))
  assert.equal(isLanClient(lanHost), true)
  assert.equal(isLanClient('10.0.1.27'), true)
  for (const address of [
    '10.0.10.5',
    '10.0.1.999',
    '127.0.0.1',
    '::1',
    '192.168.1.42',
    '10.0.1.example',
  ]) {
    assert.equal(isLanClient(address), false)
  }
})

test('one additional sender can submit frames and webhooks without inspector access', async () => {
  const sender = '127.0.0.2'
  const other = '127.0.0.3'
  const options = { tcpPort: 0, httpPort: 0, api, page: 'test', inventory }
  await assert.rejects(
    listen({ ...options, sender: '127.0.0.0/8' }),
    /single IPv4/
  )
  const svc = await listen({ ...options, sender })
  const url = 'http://' + svc.host + ':' + svc.httpPort
  const status = async () => (await fetch(url + '/status')).json()
  function send(localAddress, path, body, headers = {}) {
    return new Promise((resolve, reject) => {
      const req = request(
        url + path,
        { localAddress, method: body ? 'POST' : 'GET', headers },
        res => {
          res.resume()
          res.once('end', () => resolve(res.statusCode))
        }
      )
      req.on('error', reject)
      req.end(body)
    })
  }
  const open = localAddress =>
    connect({ host: svc.host, port: svc.tcpPort, localAddress })
  try {
    const blocked = open(other)
    await once(blocked, 'close')
    const socket = open(sender)
    try {
      await once(socket, 'connect')
      const { header } = fixture('turbo')
      const ack = once(socket, 'data')
      socket.write(header)
      assert.deepEqual((await ack)[0], header.subarray(0, 4))
      assert.equal((await status()).game, 'turbo')
    } finally {
      socket.destroy()
    }
    for (const path of [
      '/',
      '/status',
      '/inventory',
      '/capture',
      '/webhook/1',
      '/frame/1',
      '/raw/1',
    ])
      assert.equal(await send(sender, path), 403)
    assert.equal(await send(sender, '/other', '{}'), 403)
    assert.equal(await send(other, '/webhook', '{}'), 403)
    for (const file of ['events', 'events.next']) {
      const raw = JSON.stringify(
        JSON.parse(read('tests/fixtures/' + file + '.json'))[0],
        null,
        2
      )
      assert.equal(
        await send(sender, '/webhook', raw, { Host: 'outside.invalid' }),
        403
      )
      assert.match((await status()).lastWebhookError, /host or port/)
      assert.equal(
        await send(sender, '/webhook', raw, {
          Origin: 'https://outside.invalid',
        }),
        403
      )
      assert.match((await status()).lastWebhookError, /origin/)
      assert.equal(await send(sender, '/webhook', raw), 204)
      const live = await status()
      assert.equal(live.lastWebhookError, '')
      assert.equal(
        await (await fetch(url + '/webhook/' + live.webhooks[0].id)).text(),
        raw
      )
    }
    assert.equal((await status()).webhooks.length, 2)
  } finally {
    svc.close()
  }
})

test('loopback receiver acknowledges only complete frames and supports replay and normal hooks', async () => {
  const setup = { tcpPort: 0, httpPort: 0, api, page: 'test', inventory }
  const svc = await listen(setup)
  const url = 'http://127.0.0.1:' + svc.httpPort
  const socket = connect(svc.tcpPort, '127.0.0.1')
  const { header, packet } = fixture('next')
  const stream = Buffer.concat([header, packet, packet])
  try {
    await once(socket, 'connect')
    const received = []
    const ack = new Promise(resolve =>
      socket.on('data', b => {
        received.push(b)
        if (Buffer.concat(received).length === 12)
          resolve(Buffer.concat(received))
      })
    )
    socket.write(stream.subarray(0, 7))
    socket.write(stream.subarray(7))
    assert.deepEqual(
      await ack,
      Buffer.concat([header, packet, packet].map(p => p.subarray(0, 4)))
    )
    const status = await (await fetch(url + '/status')).json()
    assert.equal(status.events.length, 4)
    assert.equal(status.frames.length, 2)
    assert.equal(
      (
        await fetch(url + '/status', {
          headers: { Origin: 'http://outside.invalid' },
        })
      ).status,
      403
    )
    assert.deepEqual(
      Buffer.from(await (await fetch(url + '/capture')).arrayBuffer()),
      stream
    )
    const replay = await listen({ ...setup, replay: stream })
    try {
      const snapshot = await (
        await fetch('http://127.0.0.1:' + replay.httpPort + '/status')
      ).json()
      assert.deepEqual(snapshot.frames, status.frames)
    } finally {
      replay.close()
    }
    for (const file of ['events', 'events.next']) {
      for (const hook of JSON.parse(read('tests/fixtures/' + file + '.json'))) {
        assert.equal(
          (
            await fetch(url + '/webhook', {
              method: 'POST',
              body: JSON.stringify(hook),
            })
          ).status,
          204
        )
      }
    }
    assert.equal(
      (await (await fetch(url + '/status')).json()).webhooks.length,
      12
    )
  } finally {
    socket.destroy()
    svc.close()
  }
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

for (const game of ['turbo', 'next']) {
  test(
    game +
      ' records beyond the live buffer and reopens exact samples after restart',
    async () => {
      const dir = mkdtempSync(join(tmpdir(), 'tm-webhooks-record-'))
      const settings = {
        api,
        inventory,
        page: 'test',
        recordingDirectory: dir,
        reserveBytes: 0,
        httpPort: 0,
        tcpPort: 0,
      }
      const { header, packet } = fixture(
        game,
        'x'.repeat(game === 'turbo' ? 32768 : 0)
      )
      let svc = await listen(settings)
      const url = () => 'http://127.0.0.1:' + svc.httpPort
      const get = async path => {
        const response = await fetch(url() + path)
        assert.equal(response.status, 200, path)
        return response.json()
      }
      const socket = connect(svc.tcpPort, svc.host)
      const count = 1250
      const sample = n => {
        const p = Buffer.from(packet)
        p.writeBigUInt64LE(BigInt(n + 9000), 14)
        p.writeBigUInt64LE(BigInt(n * 16), 22)
        return p
      }
      try {
        await once(socket, 'connect')
        await transmit(socket, [header, sample(1)])
        const hook = JSON.parse(
          read(
            'tests/fixtures/' +
              (game === 'turbo' ? 'events' : 'events.next') +
              '.json'
          )
        )[0]
        const post = await fetch(url() + '/webhook', {
          method: 'POST',
          body: JSON.stringify(hook),
        })
        assert.equal(post.status, 204)
        const status = await get('/status')
        assert.equal(status.recordingError, '')
        assert.equal(status.recording.count, 1)
        const key = status.recording.id
        const path = '/recordings/' + key
        const file = join(dir, key + '.tmw')
        assert.equal((await get(path)).active, true)
        assert.deepEqual((await get(path)).markers, [{ name: 'start', id: 1 }])
        for (let i = 2; i <= count; i += 100) {
          await transmit(
            socket,
            Array.from({ length: Math.min(100, count - i + 1) }, (_, j) =>
              sample(i + j)
            )
          )
        }
        const latest = await get('/status')
        assert.equal(latest.frames.length, 600)
        assert.equal(latest.recording.count, count)
        assert.equal(
          latest.recording.size,
          header.length + count * packet.length
        )
        if (game === 'turbo')
          assert.ok(latest.recording.size > 36 * 1024 * 1024)
        assert.equal((await get(path + '/frame/1')).summary.frame, '9001')
        const full = await fetch(url() + '/capture')
        assert.equal(
          Number(full.headers.get('content-length')),
          latest.recording.size
        )
        await full.body.cancel()
        socket.end(packet.subarray(0, 19))
        await once(socket, 'close')
        assert.equal(statSync(file).size, latest.recording.size)
        assert.equal(statSync(file).mode & 0o077, 0)
        assert.match((await get('/status')).lastError, /partial frame/)
        const downloaded = await fetch(url() + path + '/capture')
        assert.equal(
          Number(downloaded.headers.get('content-length')),
          latest.recording.size
        )
        const framer = new Framer()
        let seen = 0
        for await (const bytes of downloaded.body)
          framer.push(Buffer.from(bytes), payload => {
            assert.ok(payload.equals(seen ? sample(seen) : header))
            seen++
          })
        assert.equal(seen, count + 1)
        assert.equal(framer.filled, 0)
        const other = connect(svc.tcpPort, svc.host)
        await once(other, 'connect')
        await transmit(other, [header, packet])
        assert.notEqual((await get('/status')).recording.id, key)
        other.end()
        await once(other, 'close')
        assert.equal((await get('/recordings')).length, 2)
        svc.close()
        svc = await listen(settings)
        const archive = await get(path)
        assert.equal(archive.count, count)
        assert.equal(archive.active, false)
        assert.equal(archive.last.frame, String(9000 + count))
        assert.equal(archive.first.frame, '9001')
        assert.equal(archive.markers[0].name, 'start')
        for (const i of [1, 601, 1024, 1025, count]) {
          const raw = Buffer.from(
            await (await fetch(url() + path + '/raw/' + i)).arrayBuffer()
          )
          assert.ok(raw.equals(sample(i)))
        }
        assert.equal((await fetch(url() + path + '/frame/0')).status, 404)
        assert.equal(
          (await fetch(url() + '/recordings/unknown/capture')).status,
          404
        )
        svc.close()
        appendFileSync(file, packet.subarray(0, 7))
        svc = await listen({ ...settings, replayFile: file })
        assert.equal((await get('/status')).replay, 'replay')
        const replay = await get('/recordings/replay')
        assert.equal(replay.count, count)
        assert.ok(replay.partial)
        assert.equal(
          (await get('/recordings/replay/frame/' + count)).summary.frame,
          String(9000 + count)
        )
      } finally {
        socket.destroy()
        svc.close()
        rmSync(dir, { recursive: true, force: true })
      }
    }
  )
}

test('storage failures stay visible and do not stop the live feed', async () => {
  const dir = mkdtempSync(join(tmpdir(), 'tm-webhooks-reserve-'))
  const svc = await listen({
    api,
    inventory,
    page: 'test',
    recordingDirectory: dir,
    reserveBytes: Infinity,
    httpPort: 0,
    tcpPort: 0,
  })
  const socket = connect(svc.tcpPort, svc.host)
  try {
    await once(socket, 'connect')
    const { header, packet } = fixture('turbo')
    await transmit(socket, [header, packet])
    const status = await (
      await fetch('http://127.0.0.1:' + svc.httpPort + '/status')
    ).json()
    assert.equal(status.recording, null)
    assert.match(status.recordingError, /reserve/)
    assert.equal(status.frames.length, 1)
  } finally {
    socket.destroy()
    svc.close()
    rmSync(dir, { recursive: true, force: true })
  }
})
