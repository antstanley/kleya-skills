. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/package.sh"
worker_repo apps/worker/.specs ../apps/worker/.specs/00-overview.md
printf '# Worker specs\n\nThe [repo-wide specs](../../../.specs/README.md) apply here too.\n\n- [Overview](00-overview.md)\n- [Queue](01-queue.md)\n' > apps/worker/.specs/README.md
echo '{ "name": "worker", "type": "module", "scripts": { "test": "vitest run" }, "devDependencies": { "vitest": "3.2.0" } }' > apps/worker/package.json
