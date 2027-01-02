// The oracle. openapi.yaml judges each payload on its own, then check() applies
// the rules in docs/webhook-contract.md that span several payloads.
import assert from 'node:assert/strict'
import { createHash } from 'node:crypto'
import Ajv from 'ajv@8.17.1/dist/2020.js'
import formats from 'ajv-formats@3.0.1'

// Receivers must accept unknown fields, so the public schema allows them. The
// plugin must never send one. Close every place that uses a model, rather than
// the models, so that allOf can still combine them.
function close(node) {
  if (node === null || typeof node !== 'object') return node
  if (node.additionalProperties === true) delete node.additionalProperties
  for (const child of [...Object.values(node.properties ?? {}), node.items])
    if (child?.$ref || child?.allOf || child?.oneOf || child?.type === 'object')
      child.unevaluatedProperties = false
  Object.values(node).forEach(close)
  return node
}

export function loadContract(yaml) {
  const api = close(Bun.YAML.parse(yaml))
  const ajv = formats(new Ajv({ strict: false, allErrors: true }))
  ajv.addSchema(api, 'api')
  const compile = ref =>
    ajv.compile({ $ref: 'api' + ref, unevaluatedProperties: false })
  const validators = { upload: compile('#/components/schemas/RunFile') }
  const common = {
    'Content-Type': { const: 'application/json; charset=utf-8' },
    Authorization: { pattern: '^Bearer .' },
  }
  const { parameters } = api.paths['/webhook'].post
  const isEvent = compile('#/components/schemas/Event')
  for (const [type, own] of [
    ['upload headers', []],
    ['headers', parameters],
  ])
    validators[type] = ajv.compile({
      required: ['Content-Type', ...own.map(p => p.name)],
      properties: {
        ...common,
        ...Object.fromEntries(own.map(p => [p.name, p.schema])),
      },
      additionalProperties: false,
    })
  const { mapping } = api.components.schemas.Event.discriminator
  assert.ok(parameters.every(p => p.in === 'header' && p.required))
  const eventType = parameters.find(p => p.name === 'event-type')
  assert.deepEqual(eventType.schema.enum, Object.keys(mapping))
  for (const [type, ref] of Object.entries(mapping))
    validators[type] = compile(ref)
  return (type, body) => {
    const validate = validators[type]
    assert.ok(validate, 'Unknown type ' + type)
    if (validate(body))
      return type in mapping && !isEvent(body) ? ['Not an Event'] : []
    // One bad field also makes its valid neighbors look unknown.
    const wrong = validate.errors.filter(e => !/^unevaluated/.test(e.keyword))
    return (wrong.length ? wrong : validate.errors.slice(0, 1)).map(e =>
      [e.instancePath, e.message, JSON.stringify(e.params)].join(' ')
    )
  }
}

// An example proves little if the schema would accept anything. Every object
// in it must reject a field that the contract does not define.
export function rejectsUnknownFields(problems, type, body) {
  const visit = node => {
    if (node === null || typeof node !== 'object') return
    if (!Array.isArray(node)) {
      node.unknownField = 1
      assert.ok(problems(type, body).length, 'Accepted an unknown field')
      delete node.unknownField
    }
    Object.values(node).forEach(visit)
  }
  visit(body)
}

export function check(problems, game, outputs) {
  const sent = new Map()
  const rounds = new Map()
  const attempts = new Map()
  const finishes = new Map()
  const uploads = new Map()
  const sequences = {}
  let open

  function checkRound(event) {
    const { type, roundId, sessionId, turnId } = event
    if (type === 'round_start') {
      assert.ok(!rounds.has(roundId), 'Reused round')
      open = { ...event, clock: 0 }
      rounds.set(roundId, open)
      const owners = event.entries.map(e => e.player.playerId)
      assert.equal(new Set(owners).size, owners.length, 'Duplicate starter')
      for (const { player, attemptId } of event.entries) {
        assert.ok(!attempts.has(attemptId), 'Reused attempt')
        attempts.set(attemptId, { ...player, roundId, turnId, progress: 0 })
      }
      if (event.mode.name === 'secret')
        assert.ok(event.mode.type, 'Secret mode without a type')
      return
    }
    assert.equal(roundId, open?.roundId, 'Event outside its round')
    assert.equal(sessionId, open.sessionId)
    assert.equal(turnId, open.turnId)
    const order = open.entries.map(e => e.attemptId)
    const entries = event.entries ?? (event.attemptId ? [event] : [])
    const positions = entries.map(e => order.indexOf(e.attemptId))
    assert.ok(!positions.includes(-1), 'Unknown attempt')
    const inOrder = positions.every((p, i) => !i || p > positions[i - 1])
    assert.ok(inOrder, 'Entries repeated or out of order')
    for (const { attemptId, player } of entries)
      assert.equal(player.playerId, attempts.get(attemptId).playerId)
    // Timed crossings report the crossing, so only the end is the last clock.
    if (type === 'round_end') {
      assert.ok(event.durationMs >= open.clock, 'Clock went backwards')
      open = undefined
      return
    }
    open.clock = Math.max(open.clock, event.durationMs)
    if (!event.checkpoint) return
    const attempt = attempts.get(event.attemptId)
    const { checkpointIndex, checkpointLapIndex, lapNumber } = event.checkpoint
    const perLap = open.map.checkpointsPerLap
    // One frame can hold a finish and then a respawn.
    if (type !== 'respawn')
      assert.ok(attempt.finish === undefined, 'Event after the finish')
    assert.ok(checkpointIndex >= attempt.progress, 'Progress went backwards')
    attempt.progress = checkpointIndex
    const earlier = (lapNumber - 1) * (perLap + 1)
    assert.equal(checkpointIndex, earlier + checkpointLapIndex, 'Lap position')
    if (type === 'checkpoint')
      assert.ok(checkpointLapIndex <= perLap, 'More checkpoints than the map')
    if (type === 'lap') assert.ok(open.map.isLaps, 'Lap on a map without laps')
    if (type === 'finish') {
      assert.equal(checkpointLapIndex, perLap + 1)
      attempt.finish = event.durationMs
      finishes.set(event.eventId, event)
    }
    if (game === 'turbo')
      assert.ok(!('lostMs' in event.checkpoint), 'Next-only field')
  }

  function checkEvent({ headers, body }) {
    const sequence = Number(headers['event-sequence'])
    const typed = { ...headers, 'event-sequence': sequence }
    assert.deepEqual(problems('headers', typed), [])
    const names = { type: 'type', id: 'eventId', sequence: 'sequence' }
    for (const [header, field] of Object.entries(names))
      assert.equal(headers['event-' + header], String(body[field]))
    assert.equal(headers['schema-version'], body.schemaVersion)
    if (sent.has(body.eventId))
      return assert.deepEqual(body, sent.get(body.eventId), 'Changed by retry')
    sent.set(body.eventId, body)
    assert.equal(body.source.game, game)
    assert.equal(body.source.pluginVersion, body.schemaVersion)
    assert.equal(body.sequence, sequences[body.sessionId] ?? 0, 'Sequence gap')
    sequences[body.sessionId] = body.sequence + 1
    if (game === 'next') assert.ok(!('turnId' in body), 'Turbo-only field')
    if (body.type === 'score') {
      for (const id of body.attemptIds) {
        const attempt = attempts.get(id)
        assert.equal(attempt?.playerId, body.player.playerId, 'Wrong owner')
        assert.equal(attempt.turnId, body.turnId)
        if (!body.turnId) assert.equal(attempt.finish, body.durationMs)
      }
    } else if (body.type !== 'player_name') checkRound(body)
  }

  function checkUpload({ url, headers, body }) {
    assert.ok(url.startsWith('https://'), 'Uploads need HTTPS')
    assert.deepEqual(problems('upload headers', headers), [])
    const key = body.finishEventId + body.format
    if (uploads.has(key)) assert.deepEqual(body, uploads.get(key))
    uploads.set(key, body)
    const data = Buffer.from(body.data, 'base64')
    assert.equal(body.size, data.length)
    assert.equal(body.sha256, createHash('sha256').update(data).digest('hex'))
    assert.equal(body.game, game)
  }

  for (const output of outputs) {
    if (!output.body) continue
    const upload = output.url.endsWith('/ghost')
    assert.ok(upload || output.url.endsWith('/webhook'), output.url)
    assert.ok(output.post && !output.redirect, 'Not a POST or redirects')
    const type = upload ? 'upload' : output.body.type
    try {
      assert.deepEqual(problems(type, output.body), [])
      ;(upload ? checkUpload : checkEvent)(output)
    } catch (error) {
      error.message = `${output.at} ${type}: ${error.message}`
      throw error
    }
  }
  // A file can arrive before its finish.
  for (const body of uploads.values()) {
    const finish = finishes.get(body.finishEventId)
    for (const id of ['sessionId', 'roundId', 'attemptId'])
      assert.equal(body[id], finish?.[id], 'File without its finish')
    assert.equal(body.playerId, finish.player.playerId)
  }
  for (const { path } of outputs.filter(o => o.type === 'archive')) {
    const [, attempt, finish] =
      path.match(/^storage\/Ghosts\/(.{36})-(.{36})\.(Ghost|Replay)\.Gbx$/) ??
      assert.fail(path)
    assert.equal(finishes.get(finish)?.attemptId, attempt)
  }
}
