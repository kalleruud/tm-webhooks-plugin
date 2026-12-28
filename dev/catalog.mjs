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
  let schema = 0
  for (const char of JSON.stringify(classes.map(r => [r.g, r.c, r.members]))) {
    schema = (Math.imul(schema, 31) + char.charCodeAt(0)) >>> 0
  }
  return { schema, classes }
}
