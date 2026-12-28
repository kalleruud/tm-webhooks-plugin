// The .tmw file consists exclusively of the exact wire packets. A small
// sidecar records offsets for seeking, and contains no game field values.
import { randomUUID } from 'node:crypto'
import {
  closeSync,
  createReadStream,
  fstatSync,
  ftruncateSync,
  lstatSync,
  mkdirSync,
  openSync,
  readFileSync,
  readSync,
  readdirSync,
  statfsSync,
  writeSync,
} from 'node:fs'
import { join } from 'node:path'
import { Framer, MAX_FRAME, decode, signals } from './protocol.mjs'
import { recordingCatalog } from '../catalog.mjs'

const entryBytes = 32
const pageEntries = 1024
const pageBytes = entryBytes * pageEntries
const namePattern = /^(turbo|next)-(\d{13})-([a-f0-9]{8}|clip)\.tmw$/
const hookTypes = [
  'start',
  'first_throttle',
  'checkpoint',
  'lap',
  'respawn',
  'finish',
  'end',
]
const MiB = 1024 * 1024

function writeAll(fd, bytes) {
  let done = 0
  while (done < bytes.length) {
    const n = writeSync(fd, bytes, done, bytes.length - done)
    if (!n) throw new Error('Recording write stalled')
    done += n
  }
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

// Each record stores an offset, the original two 64-bit clocks, packet
// length, mode and flags. Byte 30 is zero in pre-registration indexes.
class Index {
  pages = []
  count = 0
  size = 0
  add(packet, summary) {
    const i = this.count % pageEntries
    if (!i) this.pages.push(Buffer.alloc(pageBytes))
    const page = this.pages.at(-1)
    const at = i * entryBytes
    page.writeBigUInt64LE(BigInt(this.size), at)
    packet.copy(page, at + 8, 14, 30)
    page.writeUInt32LE(packet.length, at + 24)
    page[at + 28] = summary.mode
    page[at + 29] = summary.events ? 1 : 0
    page[at + 30] = summary.signals
    this.size += packet.length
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
  overview() {
    const frames = []
    const step = Math.max(1, Math.ceil(this.count / 1200))
    for (let i = 1; i <= this.count; i += step) {
      const sample = this.at(i)
      for (
        let j = i;
        !sample.events && j < Math.min(i + step, this.count + 1);
        j++
      )
        sample.events =
          this.pages[Math.floor((j - 1) / pageEntries)][
            ((j - 1) % pageEntries) * entryBytes + 29
          ]
      frames.push(sample)
    }
    return frames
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

function dictionary(packet, current) {
  const api = recordingCatalog(current, packet.readUInt32LE(8))
  const { codes, summary } = decode(packet, api)
  if (!codes) throw new Error('Missing recording dictionary')
  return { game: summary.game, codes, api }
}

export class Recordings {
  files = new Map()
  active = null
  recent = null
  error = ''
  constructor({ directory, api, replayFile, reserveBytes = 5 * 1024 * MiB }) {
    this.directory = directory
    this.api = api
    this.reserveBytes = reserveBytes
    if (replayFile) {
      const path = replayFile
      const { game } = dictionary(packetAt(path, 0), api)
      this.files.set('replay', {
        id: 'replay',
        path,
        game,
        started: lstatSync(path).mtimeMs,
      })
      return
    }
    mkdirSync(directory, { recursive: true, mode: 0o700 })
    for (const file of readdirSync(directory, { withFileTypes: true })) {
      const match = namePattern.exec(file.name)
      if (!match || !file.isFile()) continue
      const id = file.name.slice(0, -4)
      const path = join(directory, file.name)
      this.files.set(id, {
        id,
        path,
        game: match[1],
        started: Number(match[2]),
        clip: match[3] === 'clip',
      })
    }
  }
  list() {
    return Array.from(this.files.values(), item => ({
      ...this.describe(item),
      clip: !!item.clip,
    })).sort((a, b) => b.started - a.started)
  }
  describe(item = this.active?.item) {
    if (!item) return null
    const active = this.active?.item === item
    return {
      id: item.id,
      game: item.game,
      started: item.started,
      active,
      size: active
        ? this.active.index.size
        : (item.size ?? lstatSync(item.path).size),
      count: active ? this.active.index.count : item.count,
    }
  }
  checkSpace() {
    const fs = statfsSync(this.directory)
    if (fs.bavail * fs.bsize < this.reserveBytes + MAX_FRAME)
      throw new Error('Free disk space is below the recording reserve')
  }
  fail(error) {
    this.error = 'Recording stopped. ' + (error.code || error.message)
    this.close()
  }
  start(packet, game, codes) {
    this.close()
    this.error = ''
    try {
      this.checkSpace()
      const started = Date.now()
      const id = game + '-' + started + '-' + randomUUID().slice(0, 8)
      const path = join(this.directory, id + '.tmw')
      const item = { id, path, game, started }
      const index = new Index()
      const fd = openSync(path, 'wx', 0o600)
      this.active = {
        item,
        api: this.api,
        fd,
        index,
        codes,
        markers: [],
        nextSpaceCheck: 32 * MiB,
      }
      writeAll(fd, packet)
      index.size = packet.length
      this.files.set(id, item)
    } catch (e) {
      this.fail(e)
    }
  }
  append(packet, summary) {
    const a = this.active
    if (!a) return
    try {
      if (a.index.size >= a.nextSpaceCheck) {
        this.checkSpace()
        a.nextSpaceCheck = a.index.size + 32 * MiB
      }
      writeAll(a.fd, packet)
      a.index.add(packet, summary)
      if (a.index.count % pageEntries === 0) {
        a.indexFd ??= openSync(a.item.path + '.idx', 'wx', 0o600)
        writeAll(a.indexFd, a.index.pages.at(-1))
      }
    } catch (e) {
      this.fail(e)
    }
  }
  // Only navigation markers are retained from the separate HTTP stream.
  // Arrival order does not establish the game's exact event frame.
  mark(event) {
    const a = this.active
    if (
      !a ||
      !hookTypes.includes(event.type) ||
      event.source?.game !== a.item.game
    )
      return
    const marker = { name: event.type, id: Math.max(1, a.index.count) }
    try {
      a.markerFd ??= openSync(a.item.path + '.marks', 'wx', 0o600)
      writeAll(a.markerFd, Buffer.from(JSON.stringify(marker) + '\n'))
      a.markers.push(marker)
    } catch (e) {
      this.error = 'Could not save webhook markers. ' + (e.code || e.message)
    }
  }
  close() {
    const a = this.active
    if (!a) return
    this.active = null
    const { item, index } = a
    try {
      // A short disk write must never be advertised as a complete packet.
      if (fstatSync(a.fd).size > index.size) ftruncateSync(a.fd, index.size)
      const tail = index.count % pageEntries
      if (tail) {
        a.indexFd ??= openSync(item.path + '.idx', 'wx', 0o600)
        writeAll(a.indexFd, index.pages.at(-1).subarray(0, tail * entryBytes))
      }
    } catch (e) {
      this.error = 'Recording finalization failed. ' + (e.code || e.message)
    }
    for (const fd of [a.fd, a.indexFd, a.markerFd]) {
      if (fd !== undefined)
        try {
          closeSync(fd)
        } catch (e) {
          this.error = 'Recording close failed. ' + e.code
        }
    }
    item.size = index.size
    item.count = index.count
    this.recent = a
  }
  async open(id) {
    const item = this.files.get(id)
    if (!item) return null
    if (this.active?.item === item) return this.active
    if (this.recent?.item === item) return this.recent
    if (!this.loading) {
      this.loading = this.load(item)
        .then(result => (this.recent = result))
        .finally(() => (this.loading = null))
    }
    const result = await this.loading
    if (result.item !== item) return this.open(id)
    return result
  }
  async load(item) {
    const packet = packetAt(item.path, 0)
    const { game, codes, api } = dictionary(packet, this.api)
    if (game !== item.game) throw new Error('Recording game mismatch')
    const index = new Index()
    index.size = packet.length
    const bytes = lstatSync(item.path).size
    const markers = []
    if (item.id !== 'replay') {
      try {
        for (const line of readFileSync(item.path + '.marks', 'utf8').split(
          '\n'
        )) {
          if (!line) continue
          try {
            const marker = JSON.parse(line)
            if (
              hookTypes.includes(marker.name) &&
              Number.isSafeInteger(marker.id)
            )
              markers.push({ id: marker.id, name: marker.name })
          } catch {
            /* Interrupted final marker. */
          }
        }
      } catch (e) {
        if (e.code !== 'ENOENT') throw e
      }
      try {
        const data = readFileSync(item.path + '.idx')
        if (data.length && data.length % entryBytes === 0) {
          for (let i = 0; i < data.length; i += pageBytes)
            index.pages.push(data.subarray(i, i + pageBytes))
          index.count = data.length / entryBytes
          const last = index.at(index.count)
          if (
            index.at(1).offset === packet.length &&
            last.offset + last.bytes === bytes
          )
            index.size = bytes
          else {
            index.count = 0
            index.pages = []
          }
        }
      } catch (e) {
        if (e.code !== 'ENOENT') throw e
      }
    }
    // Standalone files and interrupted sessions are indexed incrementally.
    // Only a single protocol packet is decoded at a time.
    if (index.size < bytes) {
      const reader = new Framer()
      for await (const chunk of createReadStream(item.path, {
        start: index.size,
        highWaterMark: 1024 * 1024,
      })) {
        reader.push(chunk, p => {
          const { summary, codes: again } = decode(p, api, codes)
          if (again || summary.game !== game)
            throw new Error('Invalid recording')
          index.add(p, summary)
        })
      }
      if (reader.filled && !index.count) throw new Error('Incomplete recording')
    }
    item.size = index.size
    item.count = index.count
    return { item, index, codes, api, markers, partial: index.size !== bytes }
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
