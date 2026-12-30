import assert from 'node:assert/strict'
import { readFile } from 'node:fs/promises'

const version = /^\d+\.\d+\.\d+$/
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

function assertEntry({ player, attemptId }) {
  assert.match(player.playerId, uuid)
  assert.match(attemptId, uuid)
  for (const key of Object.keys(player))
    assert.ok(['playerId', 'name', 'profile'].includes(key))
  if (player.profile) {
    assert.ok(Object.keys(player.profile).length)
    for (const value of Object.values(player.profile))
      assert.equal(typeof value, 'string')
  }
}

function assertPosition(position) {
  for (const axis of ['x', 'y', 'z']) {
    assert.ok(Number.isFinite(position?.[axis]))
  }
}

function assertVehicle(vehicle) {
  assert.ok(Number.isInteger(vehicle.speedKmh) && vehicle.speedKmh >= 0)
  assert.ok(!('playerIndex' in vehicle))
  assertPosition(vehicle.position)
}

async function readFixture(name) {
  const url = new URL(`fixtures/${name}`, import.meta.url)
  return JSON.parse(await readFile(url, 'utf8'))
}

const mapLevels = ['white', 'green', 'blue', 'red', 'black', 'custom']

const statistics = {
  topSpeedKmh: 'integer',
  longestJumpMeters: 'number',
  longestAirTimeMs: 'integer',
  longestSkidMeters: 'number',
  longestSkidTimeMs: 'integer',
  airTimeMs: 'integer',
  skiddingTimeMs: 'integer',
}

function assertStatistics(event) {
  if (!('statistics' in event)) return
  assert.equal(event.type, 'finish')
  const fields = Object.entries(event.statistics)
  assert.ok(fields.length > 0)
  for (const [key, value] of fields) {
    assert.ok(Object.hasOwn(statistics, key))
    assert.ok(Number.isFinite(value) && value >= 0)
    if (statistics[key] === 'integer') assert.ok(Number.isInteger(value))
  }
}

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

  const start = events.find(event => event.type === 'round_start')
  const finish = events.find(event => event.type === 'finish')

  for (const event of events) {
    assertNoEmptyStrings(event)
    assert.ok(!('game' in event))
    assert.match(event.roundId, uuid)
    assert.equal(event.roundId, start.roundId)
    assert.ok(!('round' in event) && !('totalPlayers' in event))
    assert.equal(event.turnId, start.turnId)
    assert.ok(!('attempt' in event))
    if (event === start) assert.ok(!('durationMs' in event))
    else assert.ok(Number.isInteger(event.durationMs) && event.durationMs >= 0)

    assert.ok(!('vehicles' in event))
    if (event.type === 'round_start') {
      assert.ok(!('vehicle' in event))
      assert.ok(!('players' in event) && !('attempts' in event))
      assert.ok(event.entries.length > 0)
      const players = new Set()
      const attempts = new Set()
      for (const entry of event.entries) {
        assert.ok(!('playerIndex' in entry))
        if ('vehicle' in entry) assertVehicle(entry.vehicle)
        assertEntry(entry)
        assert.ok(!('attempt' in entry) && !('turnId' in entry))
        assert.notEqual(entry.attemptId, event.roundId)
        players.add(entry.player.playerId)
        attempts.add(entry.attemptId)
      }
      assert.equal(players.size, event.entries.length)
      assert.equal(attempts.size, event.entries.length)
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
    } else if (event.type === 'round_end') {
      assert.ok(!('vehicle' in event) && !('players' in event))
      if ('entries' in event) {
        assert.ok(Array.isArray(event.entries) && event.entries.length > 0)
        let previous = -1
        for (const entry of event.entries) {
          assert.ok(!('playerIndex' in entry))
          const index = start.entries.findIndex(
            e => e.attemptId === entry.attemptId
          )
          assert.ok(index > previous)
          assert.deepEqual(entry.player, {
            playerId: start.entries[index].player.playerId,
          })
          assertVehicle(entry.vehicle)
          previous = index
        }
      }
      assert.ok(
        ['completed', 'restarted', 'aborted', 'unknown'].includes(
          event.endReason
        )
      )
    } else {
      if ('vehicle' in event) assertVehicle(event.vehicle)
      const { player, attemptId } = event
      const entry = start.entries.find(
        e => e.player.playerId === player.playerId
      )
      assert.deepEqual(player, { playerId: entry.player.playerId })
      assert.equal(attemptId, entry.attemptId)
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
  'round_start',
  'first_throttle',
  'checkpoint',
  'lap',
  'respawn',
  'finish',
  'round_end',
])
assert.deepEqual(turboEvents[0].entries[0].player.profile, {
  name: 'Player One',
  login: 'player-one',
})

const nextEvents = await readFixture('events.next.json')
validateFixture(nextEvents, [
  'round_start',
  'first_throttle',
  'checkpoint',
  'finish',
  'round_end',
])
const [driver, other] = nextEvents[0].entries
assert.equal(driver.player.profile.localId, '123456789')
assert.match(driver.player.profile.accountId, uuid)
assert.deepEqual(other.player.profile, { name: 'Driver Two' })
assert.ok(!('name' in driver.player))

// Cover both present and absent cars without making telemetry mandatory.
assert.ok(!('vehicle' in driver) && other.vehicle)
assert.ok(!('entries' in turboEvents.at(-1)))
assert.equal(nextEvents.at(-1).entries[0].attemptId, other.attemptId)
const races = [...turboEvents, ...nextEvents]
for (const type of ['first_throttle', 'checkpoint', 'lap', 'respawn', 'finish'])
  assert.ok(
    races.some(event => event.type === type && event.vehicle),
    type
  )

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
  assert.match(event.player.playerId, uuid)
  for (const key of ['roundId', 'round', 'game', 'mode', 'playerId', 'name'])
    assert.ok(!(key in event))
}
for (const event of [arcade, score]) {
  assert.equal(event.type, 'score')
  assert.ok(event.attemptIds.length > 0)
  event.attemptIds.forEach(id => assert.match(id, uuid))
  for (const key of ['playerIds', 'attemptId', 'mapUid', 'captureComplete'])
    assert.ok(!(key in event))
}
assertVehicle(score.vehicle)
assert.ok(!('vehicle' in arcade) && !('vehicle' in name))
assert.match(arcade.turnId, uuid)
assert.ok(arcade.player.name)
assert.equal(name.type, 'player_name')
assert.equal(name.player.name, '7777')
assert.equal(name.player.name, turboEvents[0].entries[0].player.name)
assert.deepEqual(score.player, name.player)
const finish = turboEvents.at(-2)
assert.equal(finish.statistics.topSpeedKmh, 432)
assert.equal(finish.statistics.longestAirTimeMs, 3952)
assert.equal(finish.statistics.longestJumpMeters.toFixed(1), '380.2')
assert.deepEqual(score.attemptIds, [finish.attemptId])
assert.equal(score.player.playerId, finish.player.playerId)
assert.equal(score.durationMs, finish.durationMs)
const hotSeat = [name, ...turboEvents.slice(0, -1), score, turboEvents.at(-1)]
for (const events of [hotSeat, nextEvents]) {
  events.forEach((event, index) => {
    assert.ok(!('turnId' in event))
    assert.equal(event.sessionId, events[0].sessionId)
    assert.equal(event.sequence, index)
  })
}
assert.ok(!('durationMs' in name) && !('durationMs' in arcade))
assert.ok(!('result' in score) && !('timeMs' in score))
assert.ok(Number.isInteger(score.durationMs) && score.durationMs >= 0)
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
const apiUrl = new URL('../openapi.yaml', import.meta.url)
const openapi = await readFile(apiUrl, 'utf8')
// The finish-only constraint must cover session events too.
const baseEvent = openapi.match(/^    BaseEvent:\n((?: {6}.*\n)+)/m)
assert.match(
  openapi,
  /statistics:\n +\$ref: '#\/components\/schemas\/DrivingStatistics'/
)
assert.match(
  baseEvent[1],
  /      dependentSchemas:\n        statistics:\n          properties:\n            type:\n              const: finish/
)
for (const [field, type] of Object.entries(statistics)) {
  assert.ok(
    openapi.includes(
      `        ${field}:\n          type: ${type}\n          minimum: 0`
    )
  )
}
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
  assertStatistics(event)
  assert.match(event.eventId, uuid)
  assert.match(event.sessionId, uuid)
  assert.equal(event.source.pluginName, 'TM Webhooks')
  assert.ok(['turbo', 'next'].includes(event.source.game))
  assert.ok(Number.isInteger(event.sequence) && event.sequence >= 0)
  assert.match(
    event.occurredAt,
    /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}\.\d{3}Z$/
  )
  assert.match(event.schemaVersion, version, 'schemaVersion')
  assert.match(event.source.pluginVersion, version, 'pluginVersion')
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
