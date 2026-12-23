. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
# The tsconfig only checks .js files, so the language is JavaScript.
git_repo
spec_index
js_repo
echo '{ "compilerOptions": { "allowJs": true, "checkJs": true, "noEmit": true }, "include": ["src/**/*.js"] }' > tsconfig.json
