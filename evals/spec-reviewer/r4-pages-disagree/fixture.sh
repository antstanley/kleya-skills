. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
index 01-import.md "Import"
page .specs/01-import.md "Import" <<'X'
The host application can import notes from a text file, one note per line, with `POST /notes`.

## Limits

An imported line can have up to 1000 UTF-16 code units, the same limit as `POST /notes`.
X
