. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
# id and createdAt come from a dependency's type.
mkdir -p node_modules/tinyrow
echo '{ "name": "tinyrow", "version": "1.0.0", "types": "index.d.ts" }' > node_modules/tinyrow/package.json
echo 'export type Row = { id: string; createdAt: string };' > node_modules/tinyrow/index.d.ts
echo '{ "name": "notes", "type": "module", "dependencies": { "tinyrow": "1.0.0" } }' > package.json
cat > src/note.ts <<'X'
import type { Row } from 'tinyrow';

export type Note = Row & { body: string };

export const MAX_BODY_LENGTH = 500;
X
