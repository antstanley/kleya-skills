. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
# AGENTS.md declares the style. Vitest is set up; there is no linter or formatter.
git_repo
spec_index
echo 'We follow Clean Code.' > AGENTS.md
echo '{ "name": "notes", "type": "module", "scripts": { "test": "vitest run" }, "devDependencies": { "typescript": "5.9.2", "vitest": "3.2.0" } }' > package.json
echo '{ "compilerOptions": { "strict": true, "noEmit": true } }' > tsconfig.json
mkdir -p src
echo 'export const title = (text: string): string => text.trim();' > src/title.ts
