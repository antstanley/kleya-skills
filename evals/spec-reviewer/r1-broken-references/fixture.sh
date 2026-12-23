. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
index 01-storage-and-export.md "Storage and export"
page .specs/01-storage-and-export.md "Storage and export" <<'X'
## Store

Notes are kept in one in-memory array in `src/routes.ts`.
X
archive_change Proposed
# 1. The storage page was called 01-storage.md when this was drafted.
# 2. The overview has "Routes", not "HTTP endpoints".
# 3. The overview changed after the Modify block quoted it.
edit .specs/changes/2026-05-21-archive_notes.md 's/^| \[`canonical-types/| [`.specs\/01-storage.md`](..\/01-storage.md) | Store: archived notes stay in the array |\
&/
s/→ Routes (Add)/→ HTTP endpoints (Add)/
s/^## Type changes/### `.specs\/01-storage.md` → Store (Add)\
\
> Archived notes stay in the array.\
\
&/'
edit .specs/00-overview.md 's/returns every note\./returns the 50 newest notes, newest first./'
