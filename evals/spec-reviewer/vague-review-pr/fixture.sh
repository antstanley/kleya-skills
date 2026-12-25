. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
git init -q -b main . && git config user.name Sam && git config user.email sam@example.com
notes_spec
notes_code
edit .specs/00-overview.md 's/returns every note\./returns every note, oldest first./'
git add . && git commit -q -m "Add notes service"
git switch -q -c archive
archive_change Proposed
git add . && git commit -q -m "Propose archiving"
