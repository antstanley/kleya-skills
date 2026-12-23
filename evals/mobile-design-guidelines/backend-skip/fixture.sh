. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
index '[Worker](worker/specs/00-overview.md)'
overview worker Worker 'The worker package reads jobs from a queue and writes invoices to storage. It has no user interface.'
echo 'fn main() { worker::run() }' > main.rs
