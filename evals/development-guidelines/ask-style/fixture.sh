. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
# TypeScript shows only in the component's script tag.
jj_repo
spec_index
mkdir -p src
echo '{ "name": "board", "devDependencies": { "svelte": "5.1.0", "vitest": "3.2.0" } }' > package.json
printf '<script lang="ts">\n  let count: number = 0;\n</script>\n<button>{count}</button>\n' > src/Counter.svelte
