. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/package.sh"
worker_repo .specs/worker/specs worker/specs/00-overview.md
rust_worker
