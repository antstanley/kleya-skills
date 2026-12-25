. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
archive_code
archive_change Accepted
edit src/routes.ts 's/() => notes.filter((note) => !note.archivedAt),/() => notes,/'
cat > src/visible.ts <<'X'
import type { Note } from './note';

/** The notes that GET /notes returns: archived notes are hidden. */
export const visibleNotes = (notes: Note[]) => notes.filter((note) => !note.archivedAt);
X
