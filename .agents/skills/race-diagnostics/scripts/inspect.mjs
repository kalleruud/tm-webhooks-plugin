import { readFileSync } from 'node:fs'
import { homedir } from 'node:os'
import { join } from 'node:path'
import { parseArgs } from 'node:util'
import { Recordings } from '../../../../dev/receiver/recordings.mjs'
import { optionalFile } from '../../../../dev/receiver/format.mjs'
import { decode } from '../../../../dev/receiver/protocol.mjs'
import { fieldName } from '../../../../dev/selection.mjs'

const { values } = parseArgs({
  options: {
    directory: {
      type: 'string',
      default: join(homedir(), '.local/share/tm-webhooks/recordings'),
    },
    id: { type: 'string' },
    hooks: { type: 'boolean' },
    field: { type: 'string' },
    from: { type: 'string' },
    to: { type: 'string' },
  },
})
const { directory, id, hooks, field, from, to } = values
const archive = new Recordings({ directory })
const print = value => console.log(JSON.stringify(value))
if (!id) {
  if (hooks || field || from || to) throw Error('Select a recording with --id')
  for (const item of archive.list()) print(item)
  process.exit(0)
}

const session = await archive.open(id)
if (!session) throw Error('Unknown recording ' + id)
const { index, metadata, partial, api, codes } = session
print({
  id,
  metadata,
  partial,
  samples: index.count,
  first: index.at(1),
  last: index.at(index.count),
})

if (hooks) {
  const journal = optionalFile(join(directory, 'receipts.jsonl'))
  if (!journal) console.error('No receipt journal')
  const lines = journal?.toString('utf8').split('\n') ?? []
  if (lines.pop()) console.error('Ignoring incomplete last receipt')
  for (const line of lines) {
    const receipt = JSON.parse(line)
    if (receipt.recordingId !== id) continue
    if (!/^hooks\/\d+-[a-f0-9-]+\.json$/.test(receipt.file))
      throw Error('Unexpected receipt path')
    const event = JSON.parse(
      new TextDecoder().decode(readFileSync(join(directory, receipt.file)))
    )
    const { type, eventId, sequence, occurredAt, durationMs, endReason } = event
    print({
      receipt,
      roundId: event.roundId,
      turnId: event.turnId,
      attemptId: event.attemptId,
      sessionId: event.sessionId,
      type,
      eventId,
      sequence,
      occurredAt,
      durationMs,
      endReason,
    })
  }
}

if (!field) {
  if (from || to) throw Error('Sample ranges require --field Class.Field')
  for (const bookmark of index.bookmarks()) print({ bookmark })
} else {
  if (
    !api.classes.some(
      r =>
        r.g === session.item.game &&
        r.members.some(m => fieldName(r, m) === field)
    )
  )
    throw Error('Unknown Class.Field in recorded catalog: ' + field)
  const first = Number(from ?? index.count)
  const last = Number(to ?? first)
  if (!index.at(first) || !index.at(last) || first > last)
    throw Error('Invalid sample range')
  let matches = 0
  for (let sample = first; sample <= last; sample++) {
    const packet = archive.read(session, sample)
    const { rows, summary } = decode(packet, api, codes, true)
    for (const row of rows) {
      if (!row.name || fieldName(row) !== field) continue
      const hex = row.status
        ? undefined
        : packet.subarray(row.offset, row.offset + row.length).toString('hex')
      print({
        sample,
        frame: summary.frame,
        now: summary.now,
        phase: 'Render',
        ...row,
        hex,
      })
      matches++
    }
  }
  print({ field, first, last, matches })
}
