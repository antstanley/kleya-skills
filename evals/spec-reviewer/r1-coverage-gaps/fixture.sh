. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
index 01-storage.md "Storage"
page .specs/01-storage.md "Storage" <<'X'
## Store

Notes are kept in one in-memory array in `src/routes.ts`.
X
index 02-retention.md "Retention"
page .specs/02-retention.md "Retention" <<'X'
## Lifetime

Notes are lost when the process stops.
X
archive_change Proposed
# Storage is listed without a block, Retention has a block but is not listed,
# and no prose mentions the type ArchiveReason.
edit .specs/changes/2026-05-21-archive_notes.md 's/^| \[`canonical-types/| [`.specs\/01-storage.md`](..\/01-storage.md) | Store: archived notes stay in the array |\
&/
s/^## Type changes/### `.specs\/02-retention.md` → Lifetime (Add)\
\
> Archived notes are lost at the same time.\
\
&/
s/^    "Note": {/    "ArchiveReason": { "type": "string", "enum": ["done", "stale"] },\
&/'
