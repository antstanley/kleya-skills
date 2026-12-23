. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
archive_change Proposed
# The fragment points at a $def that exists nowhere, and drops createdAt from Note.
edit .specs/changes/2026-05-21-archive_notes.md 's/"required": \["id", "body", "createdAt"\]/"required": ["id", "body"]/
/^        "createdAt"/d
s/^        "archivedAt": .*/        "archivedAt": { "$ref": "#\/$defs\/Instant" }/'
