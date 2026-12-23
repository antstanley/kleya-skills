. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
# The change sets archivedAt on an existing note and leaves this rule in force.
edit .specs/00-overview.md 's/^\[`canonical-types/A note never changes after it is created. No route updates a stored note.\
\
&/'
archive_change Proposed
# Its prose says archivedAt, a timestamp. Its type says archived, a boolean.
edit .specs/changes/2026-05-21-archive_notes.md 's/^        "archivedAt": .*/        "archived": { "type": "boolean" }/'
