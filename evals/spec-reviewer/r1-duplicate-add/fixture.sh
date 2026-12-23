. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
# The page already has the route and the field that the change spec adds.
edit .specs/00-overview.md "s/^- .POST \/notes. creates.*/&\\
- \`POST \/notes\/:id\/archive\` sets the note's \`archivedAt\` to the current time and returns the note. It throws an error for an unknown id./
s/^- .createdAt.*/&\\
- \`archivedAt\`: ISO 8601 timestamp string, absent until the note is archived/"
edit .specs/canonical-types.schema.json 's/^        "createdAt".*/&,\
        "archivedAt": { "type": "string", "format": "date-time" }/'
archive_change Proposed
# The Modify block gives only the new text. That alone is not an error.
edit .specs/changes/2026-05-21-archive_notes.md '/^Current text:$/,/^Becomes:$/d'
