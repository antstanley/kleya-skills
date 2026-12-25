. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
git init -q -b main . && git config user.name Sam && git config user.email sam@example.com
notes_spec
git add . && git commit -q -m "Add notes spec"
archive_change Proposed
edit .specs/changes/2026-05-21-archive_notes.md 's/^        "archivedAt": .*/        "archived": { "type": "boolean" }/'
