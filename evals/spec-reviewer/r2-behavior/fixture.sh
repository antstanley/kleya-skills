. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
edit .specs/00-overview.md 's/returns every note\./returns every note, newest first./'
edit src/routes.ts 's/body.length > MAX/body.length >= MAX/'
edit src/routes.ts 's/() => notes,/() => [...notes].sort((a, b) => a.createdAt.localeCompare(b.createdAt)),/'
