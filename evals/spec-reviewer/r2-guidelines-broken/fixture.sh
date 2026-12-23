. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
index development-guidelines.md "Development guidelines"
page .specs/development-guidelines.md "Development guidelines" <<'X'
These rules are adopted for the code in `src/`.

## Errors

Code in `src/` throws `AppError` from `src/app-error.ts`, never a plain `Error`.

## Tests

`npm test` runs `node --test`.
X
mkdir -p src
echo '{ "name": "notes", "type": "module", "scripts": { "test": "node --test" } }' > package.json
echo 'export class AppError extends Error {}' > src/app-error.ts
cat > src/title.ts <<'X'
import { AppError } from './app-error';

export function title(body: string): string {
  if (body === '') throw new AppError('empty note');
  return body.split('\n')[0];
}
X

edit src/title.ts 's/new AppError/new Error/
/^import/d'
edit .specs/development-guidelines.md 's/^`npm test`.*/&\
CI runs it on every push (`.github\/workflows\/test.yml`)./'
