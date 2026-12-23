. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/package.sh"
worker_repo .specs/worker/specs worker/specs/00-overview.md
echo '{ "name": "worker", "type": "module", "scripts": { "test": "node --test", "check": "biome ci" } }' > apps/worker/package.json
echo 'export const run = (job) => job.start();' > apps/worker/index.js
