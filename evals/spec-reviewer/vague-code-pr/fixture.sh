. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
git init -q -b main . && git config user.name Sam && git config user.email sam@example.com
notes_spec
notes_code
git add . && git commit -q -m "Add notes service"
git switch -q -c limit
edit src/note.ts 's/500/1000/'
git commit -q -am "Raise the body limit"
