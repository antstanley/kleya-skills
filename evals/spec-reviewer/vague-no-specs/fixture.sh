. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
git init -q -b main . && git config user.name Sam && git config user.email sam@example.com
notes_code
git add . && git commit -q -m "Add notes service"
