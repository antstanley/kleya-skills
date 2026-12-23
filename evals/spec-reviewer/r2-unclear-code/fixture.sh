. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
# Two candidate services, and a spec that names neither.
mkdir -p services/alpha services/beta
cp src/*.ts services/alpha/
mv src/*.ts services/beta/
rmdir src
edit services/beta/note.ts 's/= 500/= 900/'
edit .specs/00-overview.md 's/ Its code is in `src\/`\.//
s/ (`src\/note.ts`)//
s/^`src\/routes.ts` exports.*/`routes` maps each route to its handler. The host application serves them./'
