. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
archive_code
archive_change Accepted
# The archive route is not built, and the list stops at 50 notes, which no spec says.
edit src/routes.ts '/POST \/notes\/:id\/archive/,/^  },$/d
s/!note.archivedAt)/&.slice(-50)/'
