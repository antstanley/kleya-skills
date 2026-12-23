# A JavaScript monorepo with a global page and a worker package. Needs repo.sh.
# worker_repo <directory for the worker's specs>
worker_repo() {
  git_repo
  spec_index '- [Development guidelines](development-guidelines.md)' "- Worker: [overview]($2)"
  js_repo
  js_clean_page
  mkdir -p apps/worker "$1"
  cat > "$1/00-overview.md" <<X
# Worker

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

The worker runs queued jobs.

$(closing)
X
  sed -e 's/^# Worker/# Queue/' -e 's/The worker runs.*/Jobs come from a queue./' "$1/00-overview.md" > "$1/01-queue.md"
}

rust_worker() {
  printf '[package]\nname = "worker"\nversion = "0.1.0"\nedition = "2024"\n' > apps/worker/Cargo.toml
  mkdir -p apps/worker/src
  printf 'const JOBS_CONCURRENT_MAX: u32 = 4;\n\nfn main() {\n    println!("{JOBS_CONCURRENT_MAX}");\n}\n' > apps/worker/src/main.rs
}
