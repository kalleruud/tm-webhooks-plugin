import { Buffer } from 'node:buffer'

export const MAX_FRAME = 4 * 1024 * 1024
export const HEADER = 34
// Navigation flags in the local seek index only. Each denotes a source that
// was present, never a guessed name submission or an inferred medal.
export const signals = {
  'Local results': 1,
  'Entry text': 2,
  'Short label': 4,
  EntrySubmit: 8,
  'Medal ghost': 16,
  'Validation ghost': 32,
  'Author ghost': 64,
  'Race event': 128,
}
// A reserved field tag switches clocks for the following sections. Old
// recordings have no switches and use the packet's Render clocks throughout.
const phases = [
  'Render',
  'BeforeScripts',
  'MainLoop',
  'GameLoop',
  'AfterScripts',
  'SimulationStep',
]
const states = [
  'ok',
  'null',
  'empty',
  'read failed',
  'unsupported type',
  'excluded',
  'limit reached',
  'failed cast',
]
const components = {
  vec2: ['float', 2],
  vec3: ['float', 3],
  int2: ['int', 2],
  int3: ['int', 3],
  nat3: ['uint', 3],
  iso4: ['float', 12],
}
const widths = {
  bool: 1,
  int8: 1,
  int16: 2,
  int64: 8,
  uint64: 8,
  double: 8,
  uint8: 1,
  uint16: 2,
  uint: 4,
  int: 4,
  float: 4,
  MwId: 4,
}

function check(test, reason) {
  if (!test) throw new Error(reason)
}

// TCP can split any value, including its own length prefix. A short final
// record is never published. Allocate at most one partial packet per client.
export class Framer {
  prefix = Buffer.alloc(4)
  packet = null
  filled = 0

  push(chunk, accept) {
    let start = 0
    while (start < chunk.length) {
      const target = this.packet ?? this.prefix
      const n = Math.min(target.length - this.filled, chunk.length - start)
      chunk.copy(target, this.filled, start, start + n)
      this.filled += n
      start += n
      if (this.filled !== target.length) continue
      if (!this.packet) {
        const size = target.readUInt32LE()
        check(size >= HEADER && size <= MAX_FRAME, 'Invalid frame length')
        this.packet = Buffer.allocUnsafe(size)
        target.copy(this.packet)
      } else {
        this.packet = null
        this.filled = 0
        accept(target)
      }
    }
  }
}

class Reader {
  pos = 0
  constructor(buf) {
    this.buf = buf
  }
  take(n) {
    const at = this.pos
    this.pos += n
    check(this.pos <= this.buf.length, 'Truncated frame')
    return at
  }
  byte() {
    return this.buf.readUInt8(this.take(1))
  }
  short() {
    return this.buf.readUInt16LE(this.take(2))
  }
  uint() {
    return this.buf.readUInt32LE(this.take(4))
  }
  int() {
    return this.buf.readInt32LE(this.take(4))
  }
  clock() {
    return this.buf.readBigUInt64LE(this.take(8)).toString()
  }
  text(read = true) {
    const length = this.uint(),
      offset = this.take(length)
    return read ? this.buf.toString('utf8', offset, this.pos) : undefined
  }
  read(type, show) {
    if (type === 'wstring' || type === 'string') return this.text(show)
    if (type.startsWith('Mw') && type.endsWith('>')) {
      const count = this.uint(),
        element = type.slice(type.indexOf('<') + 1, -1)
      check(count <= 16384, 'Invalid array length')
      const values = show ? [] : undefined
      for (let i = 0; i < count; i++) {
        const v = this.read(element, show)
        if (show) values.push(v)
      }
      return values
    }
    const vector = components[type]
    if (vector) {
      if (!show) {
        this.take(vector[1] * 4)
        return
      }
      return Array.from({ length: vector[1] }, () => this.read(vector[0], true))
    }
    if (!show) {
      this.take(widths[type] ?? 4)
      return
    }
    switch (type) {
      case 'bool':
        return this.byte() !== 0
      case 'int8':
        return this.buf.readInt8(this.take(1))
      case 'int16':
        return this.buf.readInt16LE(this.take(2))
      case 'int64':
        return this.buf.readBigInt64LE(this.take(8))
      case 'uint64':
        return this.buf.readBigUInt64LE(this.take(8))
      case 'double':
        return this.buf.readDoubleLE(this.take(8))
      case 'uint8':
        return this.byte()
      case 'uint16':
        return this.short()
      case 'uint':
      case 'MwId':
        return this.uint()
      case 'float':
        return this.buf.readFloatLE(this.take(4))
      default:
        return this.int() // signed int and native enum codes
    }
  }
}

// This is a convenience for offline analysis. Use offset and length in the
// original packet for exact bits, including NaN payloads and text bytes.
function display(v) {
  if (Array.isArray(v)) return '[' + v.map(display).join(', ') + ']'
  if (typeof v === 'string') return JSON.stringify(v)
  return Object.is(v, -0) ? '-0' : String(v)
}

export function decode(
  buffer,
  api,
  labels = {},
  includeValues = false,
  allowed
) {
  const b = new Reader(buffer)
  check(
    b.uint() === buffer.length && b.uint() === 0x31574d54,
    'Invalid TMW1 packet'
  )
  check(
    b.uint() === api.schema,
    'Inventory mismatch. Install the matching development plugin and receiver.'
  )
  const game = [null, 'turbo', 'next'][b.byte()],
    mode = b.byte()
  check(game && mode <= 4, 'Unknown game or mode')
  const summary = {
    game,
    mode,
    frame: b.clock(),
    now: b.clock(),
    dropped: b.uint(),
    bytes: buffer.length,
    fields: 0,
    events: 0,
    problems: 0,
    signals: mode === 4 ? signals['Local results'] : 0,
  }
  const rows = [],
    codes = {},
    events = []
  const source = id => {
    const row = api.classes[id - 1]
    check(row?.g === game, 'Invalid source class')
    if (allowed) check(allowed[row.id]?.length, 'Unselected diagnostic class')
    return row
  }
  if (mode === 3) {
    while (b.pos < buffer.length) {
      const cls = source(b.short()),
        field = cls.members[b.short() - 1],
        label = field?.labels?.[b.short()]
      check(label, 'Invalid enum dictionary')
      if (allowed)
        check(allowed[cls.id][field.id], 'Unselected diagnostic enum')
      codes[[cls.id, field.id, b.int()]] = label
    }
    return { summary, codes }
  }
  if (mode === 0)
    check(b.pos === buffer.length, 'Unexpected values outside local play')
  const render = { phase: phases[0], frame: summary.frame, now: summary.now }
  let timing = render,
    observation,
    path,
    cls,
    active = false
  while (b.pos < buffer.length) {
    const id = b.short()
    if (id === 0xffff) {
      const phase = b.byte()
      check(
        (mode === 2 || mode === 4) && phase < phases.length,
        'Invalid queue phase'
      )
      if (phase === 0) check(timing !== render, 'Unexpected Render marker')
      timing = phase
        ? { phase: phases[phase], frame: b.clock(), now: b.clock() }
        : render
      active = false
      continue
    }
    if (id === 0) {
      cls = source(b.short())
      observation =
        timing !== render || cls.read === 'Queue' ? timing : undefined
      const code = b.byte()
      check(states[code], 'Unknown object status')
      path = b.text()
      check(path.length <= 4096, 'Invalid source path')
      active = code === 0
      if (!active) {
        if (code === 3 || code === 6) summary.problems++
        if (includeValues)
          rows.push({
            path,
            c: cls.c,
            status: states[code],
            area: cls.area,
            ...observation,
          })
      } else if (cls.read === 'Queue' && cls.fields.Type) {
        summary.events++
        if (['CTmRaceRulesEvent', 'CSmArenaRulesEvent'].includes(cls.c))
          summary.signals |= signals['Race event']
      } else if (cls.c === 'CGameCtnGhost') {
        if (path.includes('.MedalGhosts['))
          summary.signals |= signals['Medal ghost']
        if (path.endsWith('.RaceValidateGhost'))
          summary.signals |= signals['Validation ghost']
      } else if (
        cls.c === 'CGameGhostScript' &&
        path.includes('.Map_GetAuthorGhost(')
      )
        summary.signals |= signals['Author ghost']
      continue
    }
    const field = cls?.members[(id & 0x7fff) - 1]
    check(active && field, 'Unexpected field')
    if (allowed) check(allowed[cls.id][field.id], 'Unselected diagnostic field')
    if (id & 0x8000) {
      const code = b.byte()
      check(code && states[code], 'Unknown field status')
      if (code === 3 || code === 6) summary.problems++
      if (includeValues)
        rows.push({
          path,
          c: cls.c,
          name: field.name,
          type: field.type,
          status: states[code],
          area: cls.area,
          ...observation,
        })
      continue
    }
    check(!field.blocked, 'Unexpected opaque value')
    const at = b.pos
    const event =
      cls.read === 'Queue' &&
      [
        'Type',
        'PlaygroundType',
        'GameplaySpecialType',
        'PlaygroundScriptEventType',
        'CustomEventType',
        'ModeCallbackType',
      ].includes(field.name)
    const v = b.read(field.type, includeValues || event)
    const label = field.labels ? labels[[cls.id, field.id, v]] : undefined
    if (cls.c === 'CGameManialinkScriptEvent' && label === 'EntrySubmit')
      summary.signals |= signals.EntrySubmit
    if (
      (cls.c === 'CControlEntry' && field.name === 'String') ||
      (cls.c === 'CGameManialinkEntry' && field.name === 'Value')
    )
      summary.signals |= signals['Entry text']
    if (
      (cls.c === 'CControlLabel' && field.name === 'Label') ||
      (cls.c === 'CGameManialinkLabel' && field.name === 'Value')
    )
      summary.signals |= signals['Short label']
    summary.fields++
    if (event && v !== '') {
      events.push({
        path,
        c: cls.c,
        name: field.name,
        code: display(v),
        label,
        ...timing,
      })
    }
    if (includeValues)
      rows.push({
        path,
        c: cls.c,
        name: field.name,
        type: field.type,
        area: cls.area,
        value: display(v),
        label,
        offset: at,
        length: b.pos - at,
        ...observation,
      })
  }
  check(timing === render, 'Missing Render marker')
  return { summary, rows, events }
}
