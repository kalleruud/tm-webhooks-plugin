import { readFileSync } from 'node:fs'

// Preserve the original interleaved IDs so existing TMW1 files stay readable.
export function inventory() {
  const rows = []
  for (const g of ['turbo', 'next']) {
    const file = new URL('./api/' + g + '.json', import.meta.url)
    const names = new Set()
    for (const { id, ...row } of JSON.parse(readFileSync(file, 'utf8'))) {
      if (!Number.isInteger(id) || id < 1 || id > 65535 || rows[id - 1])
        throw new Error('Invalid or duplicate API class ID: ' + id)
      if (!row.c || names.has(row.c) || row.g)
        throw new Error('Invalid or duplicate class in ' + g + ': ' + row.c)
      names.add(row.c)
      rows[id - 1] = { g, ...row }
    }
  }
  if (rows.includes(undefined)) throw new Error('Missing API class ID')
  return rows
}

export function catalog(rows = inventory()) {
  const classes = rows.map((row, index) => ({
    ...row,
    id: index + 1,
    members: Object.entries({ ...row.fields, ...row.methods }).map(
      ([name, type], n) => ({
        id: n + 1,
        name,
        type,
        labels: row.enums?.[name],
        blocked: row.blocked?.includes(name),
        when: row.when?.[name],
      })
    ),
  }))
  return describeCatalog(classes)
}

export function describeCatalog(classes) {
  let schema = 0
  for (const char of JSON.stringify(classes.map(r => [r.g, r.c, r.members]))) {
    schema = (Math.imul(schema, 31) + char.charCodeAt(0)) >>> 0
  }
  return { schema, classes }
}

// The two releases before catalog snapshots share class IDs. Preserve each
// historical field prefix and put the original queries back after it when
// new fields are appended. The schema check still rejects incompatible edits.
const originalFields = [
  114, 112, 72, 1, 17, 38, 14, 4, 5, 9, 12, 28, 47, 11, 25, 8, 9, 9, 6, 9, 5, 1,
  3, 3, 25, 16, 17, 9, 22, 19, 11, 3, 3, 4, 4, 4, 4, 7, 8, 2, 2, 7, 7, 6, 7, 10,
  10, 9, 10, 3, 5, 4, 4, 16, 11, 16, 19, 2, 2, 7, 15, 12, 12, 62, 63, 35, 62,
  61, 33, 13, 8, 1, 1, 10, 10, 5, 23, 3, 6, 33, 14, 15, 3, 5, 2, 2, 57, 66, 2,
  2, 6, 1, 1, 2, 1, 1, 3, 6, 9, 16, 3, 18, 4, 7, 12, 12, 17, 8, 3, 12, 16, 1, 1,
  7, 32, 37, 26, 23, 10, 10, 16, 12, 3, 1, 20, 19, 5, 5, 8, 8, 12, 18, 16, 18,
  3, 4, 11, 16, 11, 16, 2, 2, 7, 3, 3, 5, 2, 2, 2, 2, 2, 3, 7, 6, 9, 8, 2, 2, 6,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 3, 0, 5, 0, 3, 4, 3,
  0, 5, 0,
]
const originalMethods = { 45: 1, 61: 2, 68: 1, 122: 1, 132: 1 }

export function recordingCatalog(api, schema) {
  const initial = schema === 0x3b5c29e8
  if (schema === api.schema || (!initial && schema !== 0x0f053d2a)) return api
  const counts = initial
    ? { 29: 21, 30: 18, 99: 8, 109: 1, 110: 10, 111: 13, 114: 6 }
    : {}
  return describeCatalog(
    api.classes.slice(0, initial ? 177 : originalFields.length).map(row => {
      const fields = row.members.slice(
        0,
        counts[row.id] ?? originalFields[row.id - 1]
      )
      const methods = row.members
        .filter(m => Object.hasOwn(row.methods ?? {}, m.name))
        .slice(0, originalMethods[row.id] ?? 0)
      const original = fields.concat(methods)
      // Classes without opaque fields omitted "blocked" from the schema.
      const hasOpaque = original.some(m => m.blocked)
      const members = original.map((member, i) => ({
        ...member,
        blocked: hasOpaque ? member.blocked : undefined,
        id: i + 1,
        when:
          initial && member.name === 'SelectedName'
            ? 'Only on a verified offline name screen. Its meaning needs testing.'
            : member.when,
      }))
      return { ...row, members }
    })
  )
}
