// Builds synthetic GBX v6 run files with invented names, so no recording or
// account data is needed. https://docs.kernel.org/staging/lzo.html (version 0)
const bytes = (...parts) => Buffer.concat(parts.map(p => Buffer.from(p)))
function u32(value) {
  const buffer = Buffer.alloc(4)
  buffer.writeUInt32LE(value)
  return buffer
}
const text = value => bytes(u32(value.length), value)
const chunk = (id, data) =>
  bytes(u32(0x03092000 + id), 'PIKS', u32(data.length), data)
const reference = value => bytes(u32(0x40000000), text(value))

// A count that does not fit its opcode continues in 255 steps.
function count(value, mask) {
  if (value <= mask) return [value]
  const rest = value - mask - 1
  return [0, ...Array(Math.floor(rest / 255)).fill(0), (rest % 255) + 1]
}

// LZO1X with every match class that the plugin decodes.
function compress(body) {
  const tokens = []
  const last = new Map()
  let from = 0
  for (let i = 0; i < body.length;) {
    const key = body.toString('latin1', i, i + 3)
    const at = last.get(key)
    last.set(key, i)
    let length = 0
    if (at !== undefined && i - at < 49152)
      while (i + length < body.length && body[at + length] === body[i + length])
        length++
    if (length < 3 || i === 0) {
      i++
      continue
    }
    tokens.push({ literals: body.subarray(from, i), distance: i - at, length })
    i += length
    from = i
  }
  tokens.push({ literals: body.subarray(from) })

  const out = []
  let state = 0
  for (const [i, { literals, distance, length }] of tokens.entries()) {
    const n = literals.length
    if (i === 0 && n <= 238) out.push(17 + n)
    else if (n > 3) out.push(...count(n - 3, 15))
    for (const byte of literals) out.push(byte)
    state = Math.min(n, 4)
    if (!distance) break
    // Up to three following literals travel in the match itself.
    const next = tokens[i + 1].literals.length
    const tail = next < 4 ? next : 0
    const pair = d => [((d << 2) & 255) | tail, d >> 6]
    if (length === 3 && state === 4 && distance > 2048 && distance <= 3072) {
      const d = distance - 2049
      out.push(((d & 3) << 2) | tail, d >> 2)
    } else if (length <= 8 && distance <= 2048) {
      const d = distance - 1
      out.push(((length - 1) << 5) | ((d & 7) << 2) | tail, d >> 3)
    } else {
      const far = distance > 16384
      const [op, ...rest] = count(length - 2, far ? 7 : 31)
      const d = far ? distance - 16384 : distance - 1
      out.push((far ? 16 | ((d >> 14) << 3) : 32) | op, ...rest)
      out.push(...pair(d & 0x3fff))
    }
  }
  return bytes(out, [17, 0, 0])
}

function container(kind, size, packed) {
  const head = bytes('GBX', [6, 0], 'BUCR', u32(kind), u32(0), u32(1), u32(0))
  return bytes(head, u32(size), u32(packed.length), packed)
}
const pack = (kind, body) => container(kind, body.length, compress(body))

function run({ login = 'driver-1', map = 'ExampleMapUid', ...rest }) {
  const { time, respawns = 0, splits = [time], padding = 0 } = rest
  // Incompressible bytes that hold a part of the map and the login. Those are
  // then copied over the two longest distance classes.
  const noise = Buffer.alloc(padding)
  for (let i = 0, seed = 1; i < padding; i++) {
    seed = (Math.imul(seed, 1103515245) + 12345) >>> 0
    noise[i] = seed >>> 16
  }
  if (padding) noise.write(map)
  if (padding) noise.write(login.slice(4, 7), padding - 2400)
  return bytes(
    noise,
    chunk(5, u32(time)),
    chunk(8, u32(respawns)),
    chunk(
      11,
      bytes(u32(splits.length), ...splits.map(t => bytes(u32(t), u32(0))))
    ),
    u32(0x0309200f),
    text(login),
    u32(0x03092010),
    reference(map)
  )
}

const end = u32(0xfacade01)
const builders = {
  ghost: options => pack(0x03092000, bytes(run(options), end)),
  replay: ({ ghosts = 1, ...options }) =>
    pack(
      0x03093000,
      bytes(u32(0x03093014), u32(10), u32(ghosts), run(options), end)
    ),
  // Turbo's list of saved ghosts. `of` names the file that an entry describes.
  index: (entries, files) => {
    const ids = []
    const slots = entries.map(({ file, context, of, time, ...entry }, i) => {
      const { map = 'ExampleMapUid', size = files[of]?.length ?? 99 } = entry
      const known = ids.indexOf(map) + 1
      if (!known) ids.push(map)
      return bytes(
        text(file),
        Buffer.alloc(9),
        u32(size),
        u32(0),
        u32(context ? 1 : 0),
        context ? bytes(text(context), [0]) : [],
        i ? [] : u32(3),
        known ? u32(0x40000000 + known) : reference(map),
        context ? u32(time) : bytes(text('note'), [0])
      )
    })
    return pack(
      0x031b7000,
      bytes(u32(0x031b7000), u32(1), u32(entries.length), ...slots, end)
    )
  },
  part: ({ of, bytes: length }, files) => files[of].subarray(0, length),
  raw: ({ kind, size, packed }) => container(kind, size, Buffer.from(packed)),
}

// { name: { builder: options } } in file order.
export function buildFiles(definitions = {}) {
  const files = {}
  for (const [name, definition] of Object.entries(definitions)) {
    const [[builder, options]] = Object.entries(definition)
    files[name] = builders[builder](options, files)
  }
  return files
}
