// The recorder writes .tmw packets verbatim. These helpers read sessions
// directly from disk, including captures made before the recorder stored schemas.
import {
  closeSync,
  createReadStream,
  lstatSync,
  openSync,
  readFileSync,
  readSync,
  readdirSync,
} from 'node:fs'
import { dirname, join } from 'node:path'
import { Framer, MAX_FRAME, decode, signals } from './protocol.mjs'
import { describeCatalog, recordingCatalog } from '../catalog.mjs'

export const entryBytes = 32
const pageEntries = 1024
const pageBytes = entryBytes * pageEntries
const namePattern = /^(turbo|next)-(\d{13})-([a-f0-9]{8}|clip)\.tmw$/

function optionalFile(path) {
  try {
    return readFileSync(path)
  } catch (e) {
    if (e.code !== 'ENOENT') throw e
  }
}

export function catalogFile(directory, schema) {
  return join(directory, 'catalogs', schema + '.json')
}

export function readCatalog(directory, schema) {
  const raw = optionalFile(catalogFile(directory, schema))
  if (!raw) return
  const stored = JSON.parse(raw)
  const api = describeCatalog(stored.classes)
  if (stored.schema !== schema || api.schema !== schema)
    throw new Error('Recording catalog mismatch')
  return api
}

function readAt(fd, offset, n) {
  const bytes = Buffer.allocUnsafe(n)
  let done = 0
  while (done < n) {
    const count = readSync(fd, bytes, done, n - done, offset + done)
    if (!count) throw new Error('Incomplete recording')
    done += count
  }
  return bytes
}

function packetAt(path, offset) {
  const fd = openSync(path, 'r')
  try {
    const n = readAt(fd, offset, 4).readUInt32LE()
    if (n < 34 || n > MAX_FRAME) throw new Error('Invalid recording packet')
    return readAt(fd, offset, n)
  } finally {
    closeSync(fd)
  }
}

// Keep the original 32-byte format. The last two flags speed up offline
// discovery without copying any field data into the index.
export function indexEntry(packet, summary, offset) {
  const entry = Buffer.alloc(entryBytes)
  entry.writeBigUInt64LE(BigInt(offset))
  packet.copy(entry, 8, 14, 30)
  entry.writeUInt32LE(packet.length, 24)
  entry[28] = summary.mode
  entry[29] = summary.events ? 1 : 0
  entry[30] = summary.signals
  return entry
}

class Index {
  pages = []
  count = 0
  constructor(offset) {
    this.size = offset
  }
  add(entry) {
    const i = this.count % pageEntries
    if (!i) this.pages.push(Buffer.alloc(pageBytes))
    entry.copy(this.pages.at(-1), i * entryBytes)
    this.size += entry.readUInt32LE(24)
    this.count++
  }
  at(id) {
    if (!Number.isSafeInteger(id) || id < 1 || id > this.count) return null
    const page = this.pages[Math.floor((id - 1) / pageEntries)]
    const at = ((id - 1) % pageEntries) * entryBytes
    return {
      id,
      offset: Number(page.readBigUInt64LE(at)),
      frame: page.readBigUInt64LE(at + 8).toString(),
      now: page.readBigUInt64LE(at + 16).toString(),
      bytes: page.readUInt32LE(at + 24),
      mode: page[at + 28],
      events: page[at + 29],
    }
  }
  bookmarks() {
    const markers = []
    let previous = 0
    for (let i = 0; i < this.count; i++) {
      const page = this.pages[Math.floor(i / pageEntries)]
      const flags = page[(i % pageEntries) * entryBytes + 30]
      const appeared = flags & ~previous
      if (appeared)
        for (const [name, bit] of Object.entries(signals))
          if (appeared & bit) markers.push({ name, id: i + 1 })
      previous = flags
    }
    return markers
  }
}

function dictionary(path, current) {
  const packet = packetAt(path, 0)
  const schema = packet.readUInt32LE(8)
  const api =
    readCatalog(dirname(path), schema) ??
    (current && recordingCatalog(current, schema))
  if (!api) throw new Error('Missing field catalog for schema ' + schema)
  const { codes, summary } = decode(packet, api)
  if (!codes) throw new Error('Missing recording dictionary')
  return { game: summary.game, codes, api, offset: packet.length }
}

function legacyMarkers(path) {
  const markers = []
  const lines = optionalFile(path + '.marks')?.toString('utf8') ?? ''
  for (const line of lines.split('\n')) {
    if (!line) continue
    try {
      const marker = JSON.parse(line)
      if (typeof marker.name === 'string' && Number.isSafeInteger(marker.id))
        markers.push(marker)
    } catch {
      /* Interrupted final marker. */
    }
  }
  return markers
}

export class Recordings {
  files = new Map()
  constructor({ directory, api, replayFile }) {
    this.api = api
    if (replayFile) {
      const { game } = dictionary(replayFile, api)
      this.files.set('replay', {
        id: 'replay',
        path: replayFile,
        game,
        started: lstatSync(replayFile).mtimeMs,
      })
      return
    }
    for (const file of readdirSync(directory, { withFileTypes: true })) {
      const match = namePattern.exec(file.name)
      if (!match || !file.isFile()) continue
      const id = file.name.slice(0, -4)
      this.files.set(id, {
        id,
        path: join(directory, file.name),
        game: match[1],
        started: Number(match[2]),
        clip: match[3] === 'clip',
      })
    }
  }
  list() {
    return Array.from(this.files.values(), ({ path, ...item }) => ({
      ...item,
      size: lstatSync(path).size,
    })).sort((a, b) => b.started - a.started)
  }
  async open(id) {
    const item = this.files.get(id)
    if (!item) return null
    const { game, codes, api, offset } = dictionary(item.path, this.api)
    if (game !== item.game) throw new Error('Recording game mismatch')
    const metadata = JSON.parse(optionalFile(item.path + '.json') ?? 'null')
    const index = new Index(offset)
    const bytes = lstatSync(item.path).size
    const data = optionalFile(item.path + '.idx')
    // Trust only the contiguous prefix within the size we opened. A live
    // writer may have appended more samples since the file was statted.
    if (data) {
      for (let at = 0; at + entryBytes <= data.length; at += entryBytes) {
        const entry = data.subarray(at, at + entryBytes)
        const n = entry.readUInt32LE(24)
        if (
          entry.readBigUInt64LE() !== BigInt(index.size) ||
          n < 34 ||
          n > MAX_FRAME ||
          index.size + n > bytes
        )
          break
        index.add(entry)
      }
    }
    // A missing or interrupted index can be rebuilt without writing to disk.
    if (index.size < bytes) {
      const reader = new Framer()
      for await (const chunk of createReadStream(item.path, {
        start: index.size,
        end: bytes - 1,
        highWaterMark: 1024 * 1024,
      })) {
        reader.push(chunk, p => {
          const { summary, codes: again } = decode(p, api, codes)
          if (again || summary.game !== game)
            throw new Error('Invalid recording')
          index.add(indexEntry(p, summary, index.size))
        })
      }
    }
    return {
      item,
      index,
      codes,
      api,
      metadata,
      markers: legacyMarkers(item.path),
      partial: index.size !== bytes || !!metadata?.error,
    }
  }
  read(record, id) {
    const entry = record.index.at(id)
    if (!entry) return null
    const packet = packetAt(record.item.path, entry.offset)
    if (packet.length !== entry.bytes)
      throw new Error('Invalid recording index')
    return packet
  }
}
