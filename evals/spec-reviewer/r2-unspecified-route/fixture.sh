. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
edit src/routes.ts "s/^};/  'DELETE \/notes': () => { notes.length = 0; },\\
};/"
