import { Buffer } from 'node:buffer'
import { readFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'

export const defaultCapture = fileURLToPath(
  new URL('./capture.json', import.meta.url)
)

// The generator and receiver assign identical bits without changing TMW1 IDs.
// Bit 0 enables extra queue callbacks. Each class has a section bit, a traversal
// bit (including routes to selected children) and one bit per member.
export function layout(api, game) {
  let slot = 2 * api.classes.length + 1
  const rows = new Map()
  for (const row of api.classes) {
    if (row.g !== game) continue
    rows.set(row.c, {
      ...row,
      visit: api.classes.length + row.id,
      members: row.members.map(m => ({ ...m, slot: slot++ })),
    })
  }
  return { rows, words: Math.ceil(slot / 32) }
}

function patterns(list, key, names) {
  if (!Array.isArray(list)) throw new Error(key + ' must be an array')
  return list.map(pattern => {
    if (typeof pattern !== 'string' || !/^(?:\*|[\w*]+\.[\w*]+)$/.test(pattern))
      throw new Error('Use Class.Field or * in ' + key + ': ' + pattern)
    const re =
      pattern === '*'
        ? /^.*$/
        : new RegExp(
            '^' + pattern.replace('.', '\\.').replace(/\*+/g, '[^.]*') + '$'
          )
    if (!names.some(name => re.test(name)))
      throw new Error(
        'No diagnostic fields match ' + key + ' pattern ' + pattern
      )
    return re
  })
}

export function fieldName(row, member) {
  return row.c + '.' + member.name.split('(')[0]
}

export function readCapture(api, file = defaultCapture) {
  const config = JSON.parse(readFileSync(file, 'utf8').replace(/^\uFEFF/, ''))
  if (!config || typeof config !== 'object' || Array.isArray(config))
    throw new Error('Expected a capture configuration object')
  for (const key of Object.keys(config))
    if (key !== 'include' && key !== 'exclude')
      throw new Error('Unknown capture option: ' + key)
  const { include = ['*'], exclude = [] } = config
  const names = api.classes.flatMap(row =>
    row.members.map(m => fieldName(row, m))
  )
  const allow = patterns(include, 'include', names)
  const deny = patterns(exclude, 'exclude', names)
  const selected = new Set(
    names.filter(
      n => allow.some(re => re.test(n)) && !deny.some(re => re.test(n))
    )
  )
  if (!selected.size) throw new Error('No diagnostic fields selected')
  return game => {
    const { rows, words } = layout(api, game)
    const bits = new Array(words * 32).fill(false)
    const allowed = []
    let count = 0,
      total = 0
    for (const row of rows.values()) {
      allowed[row.id] = []
      for (const m of row.members) {
        total++
        if (!selected.has(fieldName(row, m))) continue
        bits[m.slot] = bits[row.id] = bits[row.visit] = true
        allowed[row.id][m.id] = true
        count++
      }
    }
    // Links can form cycles. Walk back from the selected classes until stable.
    const parents = new Map()
    for (const row of rows.values()) {
      const links = Object.values(row.links ?? {})
      if (row.c === 'CSmPlayer') links.push(['CSceneVehicleVis'])
      for (const [type, ...targets] of links) {
        for (const c of targets.length ? targets : [type]) {
          if (!parents.has(c)) parents.set(c, [])
          parents.get(c).push(row)
        }
      }
    }
    const pending = [...rows.values()].filter(r => bits[r.visit])
    for (const child of pending) {
      if (child.read === 'Queue') bits[0] = true
      for (const parent of parents.get(child.c) ?? []) {
        if (bits[parent.visit]) continue
        bits[parent.visit] = true
        pending.push(parent)
      }
    }
    const full = count === total
    if (full) bits.fill(true) // Preserve missing/empty route markers too.
    const reply = Buffer.alloc(16 + words * 4)
    reply.write('SEL1')
    reply.writeUInt32LE(api.schema, 4)
    reply.writeUInt32LE(game === 'turbo' ? 1 : 2, 8)
    reply.writeUInt32LE(words, 12)
    bits.forEach((on, i) => {
      if (on) reply[16 + (i >> 3)] |= 1 << (i & 7)
    })
    return { reply, full, allowed, total, config: { include, exclude, count } }
  }
}
