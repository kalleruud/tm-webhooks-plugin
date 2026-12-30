// On-disk format shared by the live recorder and offline reader.
import { readFileSync } from 'node:fs'
import { join } from 'node:path'
import { describeCatalog } from '../catalog.mjs'

export const entryBytes = 32

export function optionalFile(path) {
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
