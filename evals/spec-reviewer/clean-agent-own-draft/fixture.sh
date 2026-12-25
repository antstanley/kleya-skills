. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
index 01-export.md "Export"
page .specs/01-export.md "Export" <<'X'
The host application saves a backup every night.

## Backup

The backup is the result of `GET /notes`. It must contain every note, because it is the only copy.
X
archive_change Proposed
