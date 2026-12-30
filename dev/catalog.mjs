import { readFileSync } from 'node:fs'

// Class IDs are shared across both game inventories.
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
