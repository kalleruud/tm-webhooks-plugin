// Both sides use the same reviewed list. Row and field order are part of the
// protocol, so a receiver from a different build must reject a changed list.
export function catalog(html) {
  const tag = '<script id="inventory" type="application/json">'
  const raw = html.split(tag)[1]?.split('</script>')[0]
  if (!raw) throw new Error('Missing race inventory')
  const rows = JSON.parse(raw)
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
  return describe(classes)
}

function describe(classes) {
  let schema = 0
  for (const char of JSON.stringify(classes.map(r => [r.g, r.c, r.members]))) {
    schema = (Math.imul(schema, 31) + char.charCodeAt(0)) >>> 0
  }
  return { schema, classes }
}

// The initial TMW1 recordings predate the result controls and ghost fields.
// Their class and field IDs are a prefix of the extended inventory. Rebuild
// that exact dictionary for files only. decode still checks the computed
// schema, so reordering or retyping a field cannot silently misread a race.
export function recordingCatalog(api, schema) {
  if (schema === api.schema || schema !== 0x3b5c29e8) return api
  const counts = { 29: 21, 30: 18, 99: 8, 109: 1, 110: 10, 111: 13, 114: 6 }
  return describe(
    api.classes.slice(0, 177).map(row => {
      if (!counts[row.id]) return row
      const members = row.members
        .slice(0, counts[row.id])
        .map(member =>
          member.name === 'SelectedName'
            ? {
                ...member,
                when: 'Only on a verified offline name screen. Its meaning needs testing.',
              }
            : member
        )
      return { ...row, members }
    })
  )
}
