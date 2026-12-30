import assert from 'node:assert/strict'
import { readFile, writeFile } from 'node:fs/promises'

const info = await readFile(new URL('../info.toml', import.meta.url), 'utf8')
const version = info.match(/^version\s*=\s*"(\d+\.\d+\.\d+)"/m)?.[1]
assert.ok(version, 'Expected a numeric release version in info.toml')

async function readVersioned(path, pattern) {
  const url = new URL(path, import.meta.url)
  const text = await readFile(url, 'utf8')
  if (!process.argv.includes('--sync-version')) return text
  const updated = text.replace(pattern, (_, prefix) => prefix + version)
  if (updated !== text) await writeFile(url, updated)
  return updated
}

const uuid =
  /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/

function assertNoEmptyStrings(value, path = '$') {
  if (typeof value === 'string') {
    assert.notEqual(value, '', `${path} must not be an empty string`)
    return
  }
  if (Array.isArray(value)) {
    value.forEach((item, index) =>
      assertNoEmptyStrings(item, `${path}[${index}]`)
    )
    return
  }
  if (value && typeof value === 'object') {
    for (const [key, child] of Object.entries(value)) {
      assertNoEmptyStrings(child, `${path}.${key}`)
    }
  }
}

function assertPlayer(player, index) {
  assert.ok(player)
  assert.equal(player.playerIndex, index)
  for (const key of ['attemptId', 'participantId', 'sessionId', 'turnId'])
    assert.ok(!(key in player))
  for (const key of ['name', 'login', 'localId', 'accountId']) {
    if (key in player) assert.equal(typeof player[key], 'string', key)
  }
}

function assertPosition(position) {
  for (const axis of ['x', 'y', 'z']) {
    assert.ok(Number.isFinite(position?.[axis]))
  }
}

async function readFixture(name) {
  const fields = /("(?:schemaVersion|pluginVersion)"\s*:\s*")[^"]+/g
  return JSON.parse(await readVersioned(`fixtures/${name}`, fields))
}

const mapLevels = ['white', 'green', 'blue', 'red', 'black', 'custom']

// Mirrors NormalizeMapType in src/adapters/GameAdapter.as.
const mapTypePrefix = 'TrackMania\\'
function normalizeMapType(value) {
  return value.slice(0, mapTypePrefix.length).toLowerCase() ===
    mapTypePrefix.toLowerCase()
    ? mapTypePrefix + value.slice(mapTypePrefix.length)
    : value
}

function validateFixture(events, expectedEventTypes) {
  assert.deepEqual(
    events.map(event => event.type),
    expectedEventTypes
  )

  const start = events.find(event => event.type === 'start')
  const finish = events.find(event => event.type === 'finish')

  for (const event of events) {
    assertNoEmptyStrings(event)
    assert.match(event.eventId, uuid)
    assert.ok(!('game' in event))
    assert.match(event.round.roundId, uuid)
    assert.deepEqual(event.round, start.round)
    assert.equal(event.source.pluginName, 'TM Webhooks')
    assert.ok(['turbo', 'next'].includes(event.source.game))
    assert.ok(Number.isInteger(event.sequence) && event.sequence >= 0)
    assert.ok(Number.isInteger(event.durationMs) && event.durationMs >= 0)
    assert.match(
      event.occurredAt,
      /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}\.\d{3}Z$/
    )

    if (event.type === 'start') {
      assert.equal(event.players.length, event.round.totalPlayers)
      assert.equal(event.attempts.length, event.players.length)
      for (const key of ['participantId', 'attemptId']) {
        const ids = event.attempts.map(attempt => attempt[key])
        assert.equal(new Set(ids).size, event.players.length, key)
      }
      event.attempts.forEach((attempt, index) => {
        assert.notEqual(attempt.attemptId, event.round.roundId)
        assert.equal(attempt.playerIndex, index)
        assert.match(attempt.attemptId, uuid)
        assert.match(attempt.participantId, uuid)
      })
      event.players.forEach((player, index) => assertPlayer(player, index))
      assert.ok('map' in event)
      assert.ok(event.mode)
      if (event.map !== null) {
        for (const field of ['name', 'uid', 'author', 'environment', 'type']) {
          assert.equal(typeof event.map[field], 'string')
        }
        if ('level' in event.map) assert.ok(mapLevels.includes(event.map.level))
        assert.equal(event.map.type, normalizeMapType(event.map.type))
        assert.ok(event.map.medalTimesMs)
        for (const medal of ['author', 'gold', 'silver', 'bronze']) {
          assert.ok(Number.isInteger(event.map.medalTimesMs[medal]))
          assert.ok(event.map.medalTimesMs[medal] >= 0)
        }
        assert.equal(typeof event.map.isLaps, 'boolean')
        if (!event.map.isLaps) assert.ok(!('totalLaps' in event.map))
        if ('totalLaps' in event.map) {
          assert.ok(Number.isInteger(event.map.totalLaps))
          assert.ok(event.map.totalLaps > 0)
        }
        assert.ok(Number.isInteger(event.map.checkpointsPerLap))
        assert.ok(event.map.checkpointsPerLap >= 0)
        if ('startPosition' in event.map)
          assertPosition(event.map.startPosition)
        for (const field of ['checkpointPositions', 'finishPositions']) {
          if (!(field in event.map)) continue
          const positions = event.map[field]
          assert.ok(Array.isArray(positions) && positions.length > 0)
          positions.forEach(assertPosition)
        }
      }
      assert.ok(
        [
          'campaign',
          'arcade',
          'hot-seat',
          'split-screen',
          'secret',
          'solo',
          'unknown',
        ].includes(event.mode.name)
      )
      assert.notEqual(event.mode.type, 'script')
      if (event.mode.name === 'secret') assert.ok(event.mode.type)
    } else if (event.type === 'end') {
      assert.ok(
        ['completed', 'restarted', 'aborted', 'unknown'].includes(
          event.endReason
        )
      )
    } else {
      assertPlayer(event.player, event.player.playerIndex)
      assert.deepEqual(event.attempt, start.attempts[event.player.playerIndex])
      if (event.type !== 'first_throttle') assert.ok(event.checkpoint)
    }
  }

  assert.ok(start)
  assert.ok(finish)
  if (events.some(event => event.type === 'lap')) {
    const lap = events.find(event => event.type === 'lap')
    assert.equal(lap.checkpoint.checkpointLapIndex, 0)
  }
  assert.equal(
    finish.checkpoint.checkpointLapIndex,
    start.map.checkpointsPerLap + 1
  )
}

const turboEvents = await readFixture('events.json')
validateFixture(turboEvents, [
  'start',
  'first_throttle',
  'checkpoint',
  'lap',
  'respawn',
  'finish',
  'end',
])
assert.equal(turboEvents[0].players[0].login, 'player-one')
assert.ok(!('localId' in turboEvents[0].players[0]))
assert.ok(!('accountId' in turboEvents[0].players[0]))

const nextEvents = await readFixture('events.next.json')
validateFixture(nextEvents, [
  'start',
  'first_throttle',
  'checkpoint',
  'finish',
  'end',
])
assert.equal(nextEvents[0].players[0].localId, '123456789')
assert.match(nextEvents[0].players[0].accountId, uuid)
assert.equal(nextEvents[2].player.name, 'Driver Two')
assert.ok(!('login' in nextEvents[2].player))
assert.ok(!('localId' in nextEvents[2].player))
assert.ok(!('accountId' in nextEvents[2].player))

console.log(
  `Validated ${turboEvents.length + nextEvents.length} webhook event fixtures.`
)

// The original fixtures cover unavailable geometry. Landmark lists are
// independent of an unambiguous spawn, checkpoint counts and lap counts.
for (const events of [turboEvents, nextEvents]) {
  const types = events.map(event => event.type)
  const variant = structuredClone(events)
  const map = variant[0].map
  const a = { x: 0, y: 0.5, z: -12 }
  const b = { x: 32, y: -1, z: 0 }
  map.finishPositions = [b, a]
  validateFixture(variant, types)
  map.checkpointPositions = [b, a, a, b]
  validateFixture(variant, types)
  map.startPosition = a
  validateFixture(variant, types)
  for (const invalid of [
    null,
    {},
    [0, 0, 0],
    { ...a, y: '0' },
    { ...b, z: NaN },
  ]) {
    map.startPosition = invalid
    assert.throws(() => validateFixture(variant, types))
  }
  delete map.startPosition
  for (const field of ['checkpointPositions', 'finishPositions']) {
    for (const invalid of [
      null,
      a,
      [],
      [a, { x: 1, y: 2 }],
      [{ ...b, x: Infinity }],
    ]) {
      map[field] = invalid
      assert.throws(() => validateFixture(variant, types))
    }
    delete map[field]
  }
}

// Representative session payloads: arcade score, confirmed Hot Seat name and finish.
const [arcade, name, score] = await readFixture('session-events.json')
for (const event of [arcade, name, score]) {
  assertNoEmptyStrings(event)
  assert.match(event.eventId, uuid)
  assert.match(event.sessionId, uuid)
  assert.ok(
    !('round' in event) && !('game' in event) && !('durationMs' in event)
  )
}
assert.equal(arcade.type, 'score')
assert.equal(arcade.mode, 'arcade')
assert.match(arcade.turnId, uuid)
arcade.participantIds.forEach(id => assert.match(id, uuid))
arcade.attemptIds.forEach(id => assert.match(id, uuid))
assert.equal(typeof arcade.captureComplete, 'boolean')
assert.equal(name.type, 'player_name')
assert.match(name.participantId, uuid)
assert.equal(score.mode, 'hot-seat')
assert.equal(score.sessionId, name.sessionId)
assert.equal(score.participantId, name.participantId)
assert.equal(score.player.name, name.name)
assert.equal(score.sequence, name.sequence + 1)
assert.match(score.attemptId, uuid)
assert.equal(score.result.status, 'finished')
assert.ok(Number.isInteger(score.result.timeMs) && score.result.timeMs >= 0)
console.log('Validated arcade score and Hot Seat name/score payloads.')
// Validate every recognized level and omission, using complete event fixtures
// from each game. Invalid strings and null must fail rather than imply a level.
const levelCases = await readFixture('map-levels.json')
for (const events of [turboEvents, nextEvents]) {
  const types = events.map(event => event.type)
  for (const testCase of levelCases) {
    const variant = structuredClone(events)
    delete variant[0].map.level
    if ('level' in testCase) {
      variant[0].map.level = testCase.level
    }
    validateFixture(variant, types)
  }
  for (const invalid of ['unknown', 'White', '', null, 0]) {
    const variant = structuredClone(events)
    variant[0].map.level = invalid
    assert.throws(() => validateFixture(variant, types))
  }
}

// Keep the required event-type header, discriminator and fixtures in sync.
const openapi = await readVersioned('../openapi.yaml', /^(  version: )\S+/m)
const apiVersion = openapi.match(/^  version: (\S+)$/m)?.[1]
assert.equal(apiVersion, version, 'OpenAPI version')
const header = openapi.match(/- name: event-type\n((?: {10}.*\n|\s*\n)+)/)
assert.ok(header, 'openapi.yaml must declare the event-type header')
assert.match(header[1], /^ {10}in: header$/m, 'event-type must be a header')
assert.match(header[1], /^ {10}required: true$/m, 'event-type must be required')
const enumLine = header[1].match(/^ {12}enum:\s*\[([^\]]*)\]/m)
assert.ok(enumLine, 'event-type must declare an enum')
const headerTypes = enumLine[1]
  .split(',')
  .map(value => value.trim())
  .filter(Boolean)
assert.doesNotMatch(openapi, /- name: event_type\b/)
const mapping = openapi.match(/ {8}mapping:\n((?: {10}\w+: .*\n)+)/)
assert.ok(mapping, 'openapi.yaml must declare the Event discriminator mapping')
const discriminatorTypes = [...mapping[1].matchAll(/^ {10}(\w+):/gm)].map(
  match => match[1]
)
assert.deepEqual([...headerTypes].sort(), [...discriminatorTypes].sort())
for (const event of [...turboEvents, ...nextEvents, arcade, name, score]) {
  assert.equal(event.schemaVersion, version, 'schemaVersion')
  assert.equal(event.source.pluginVersion, version, 'pluginVersion')
  assert.ok(headerTypes.includes(event.type))
}

// Equivalent Trackmania map-type prefixes normalise to TrackMania\ while
// suffixes and unrelated values stay intact. Raw variants with another prefix
// spelling must fail fixture validation.
const mapTypeCases = await readFixture('map-types.json')
for (const testCase of mapTypeCases) {
  assert.equal(normalizeMapType(testCase.raw), testCase.type)
  assert.equal(normalizeMapType(testCase.type), testCase.type)
}
assert.notEqual(
  normalizeMapType('Trackmania\\Race'),
  normalizeMapType('Trackmania\\RaceCE')
)
for (const events of [turboEvents, nextEvents]) {
  const types = events.map(event => event.type)
  for (const testCase of mapTypeCases) {
    const variant = structuredClone(events)
    variant[0].map.type = testCase.type
    validateFixture(variant, types)
    if (testCase.raw !== testCase.type) {
      variant[0].map.type = testCase.raw
      assert.throws(() => validateFixture(variant, types))
    }
  }
}
