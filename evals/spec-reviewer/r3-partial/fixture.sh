. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
archive_code
archive_change Accepted
# The filter is built, the field is a boolean instead of a timestamp, and there is no route.
edit src/note.ts 's/archivedAt?: string/archivedAt?: boolean/'
edit src/routes.ts '/POST \/notes\/:id\/archive/,/^  },$/d'
