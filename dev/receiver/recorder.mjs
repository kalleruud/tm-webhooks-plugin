import { randomUUID } from 'node:crypto'
import {
  closeSync,
  fstatSync,
  ftruncateSync,
  mkdirSync,
  openSync,
  readSync,
  renameSync,
  statfsSync,
  unlinkSync,
  writeSync,
} from 'node:fs'
import { join } from 'node:path'
import { MAX_FRAME } from './protocol.mjs'
import { catalogFile, readCatalog, indexEntry, entryBytes } from './format.mjs'

const MiB = 1024 * 1024
const checkInterval = 32 * MiB

function writeAll(fd, bytes) {
  let done = 0
  while (done < bytes.length) {
    const n = writeSync(fd, bytes, done, bytes.length - done)
    if (!n) throw new Error('Recording write stalled')
    done += n
  }
}

// Readers must never see part of a body, schema or metadata update.
function publish(path, bytes) {
  const temp = path + '.' + randomUUID() + '.tmp'
  const fd = openSync(temp, 'wx', 0o600)
  try {
    try {
      writeAll(fd, bytes)
    } finally {
      closeSync(fd)
    }
    renameSync(temp, path)
  } catch (e) {
    unlinkSync(temp)
    throw e
  }
}

function json(value) {
  return Buffer.from(JSON.stringify(value) + '\n')
}

// Receipt fields are generated locally and each line fits in 4 KiB. Recover
// only an interrupted last line. Never rewrite the saved request bodies.
function saveDelivery(directory, receipt, bytes) {
  const fd = openSync(join(directory, 'receipts.jsonl'), 'a+', 0o600)
  try {
    const size = fstatSync(fd).size
    const tail = Buffer.alloc(Math.min(4096, size))
    const from = size - tail.length
    if (size && readSync(fd, tail, 0, tail.length, from) !== tail.length)
      throw new Error('Incomplete receipt read')
    const end = tail.lastIndexOf(10) + 1
    if (end < tail.length) {
      if (!end && from) throw new Error('Corrupt receipt journal')
      ftruncateSync(fd, from + end)
    }
    publish(join(directory, receipt.file), bytes)
    writeAll(fd, json(receipt))
  } finally {
    closeSync(fd)
  }
}

export class Recorder {
  active = null

  constructor({ directory, api, reserveBytes = 5 * 1024 * MiB }) {
    if (!directory) throw new Error('Recording directory required')
    this.directory = directory
    this.api = api
    this.reserveBytes = reserveBytes
    for (const sub of ['catalogs', 'hooks'])
      mkdirSync(join(directory, sub), { recursive: true, mode: 0o700 })
  }

  checkSpace(extra) {
    const fs = statfsSync(this.directory)
    if (fs.bavail * fs.bsize < this.reserveBytes + extra)
      throw new Error('Free disk space is below the recording reserve')
  }

  start(packet, summary, capture) {
    if (this.active) throw new Error('Recording already active')
    this.checkSpace(checkInterval + MAX_FRAME)
    const schema = this.api.schema
    if (!readCatalog(this.directory, schema))
      publish(catalogFile(this.directory, schema), json(this.api))
    const started = Date.now()
    const id = summary.game + '-' + started + '-' + randomUUID().slice(0, 8)
    const path = join(this.directory, id + '.tmw')
    const fd = openSync(path, 'wx', 0o600)
    const metadata = {
      id,
      game: summary.game,
      schema,
      capture,
      started,
      stopped: null,
      samples: 0,
      bytes: 0,
      droppedAtStart: summary.dropped,
      dropped: summary.dropped,
      error: null,
    }
    this.active = {
      path,
      fd,
      metadata,
      nextCheck: checkInterval,
      nextUpdate: started + 5000,
    }
    writeAll(fd, packet)
    metadata.bytes = packet.length
    this.active.indexFd = openSync(path + '.idx', 'wx', 0o600)
    publish(path + '.json', json(metadata))
    return id
  }

  append(packet, summary) {
    const session = this.active
    const { metadata } = session
    if (metadata.bytes >= session.nextCheck) {
      this.checkSpace(checkInterval + MAX_FRAME)
      session.nextCheck = metadata.bytes + checkInterval
    }
    const entry = indexEntry(packet, summary, metadata.bytes)
    writeAll(session.fd, packet)
    metadata.bytes += packet.length
    metadata.samples++
    metadata.dropped = summary.dropped
    writeAll(session.indexFd, entry)
    if (metadata.samples === 1 || Date.now() >= session.nextUpdate) {
      publish(session.path + '.json', json(metadata))
      session.nextUpdate = Date.now() + 5000
    }
  }

  webhook(bytes, source, game) {
    this.checkSpace(bytes.length + 4096)
    const received = Date.now()
    const file = 'hooks/' + received + '-' + randomUUID() + '.json'
    const receipt = { file, received }
    const metadata = this.active?.metadata
    if (metadata && source === this.active && metadata.game === game) {
      receipt.recordingId = metadata.id
      if (metadata.samples) receipt.sample = metadata.samples
    }
    saveDelivery(this.directory, receipt, bytes)
  }

  close(error = null) {
    const session = this.active
    if (!session) return
    this.active = null
    const { metadata } = session
    metadata.error = error
    let failure
    for (const fd of [session.fd, session.indexFd]) {
      if (fd === undefined) continue
      try {
        // A short write must never appear as a complete packet or index entry.
        const size = fstatSync(fd).size
        const complete =
          fd === session.fd ? metadata.bytes : size - (size % entryBytes)
        if (size > complete) ftruncateSync(fd, complete)
      } catch (e) {
        failure ??= e
      }
      try {
        closeSync(fd)
      } catch (e) {
        failure ??= e
      }
    }
    metadata.stopped = Date.now()
    if (failure) metadata.error ??= failure.message
    // A failed initial dictionary has no readable packets.
    if (!metadata.bytes) {
      unlinkSync(session.path)
      if (failure) throw failure
      return
    }
    publish(session.path + '.json', json(metadata))
    if (failure) throw failure
    return metadata
  }
}
