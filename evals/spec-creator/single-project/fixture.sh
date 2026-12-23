. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
mkdir src
echo '{ "name": "jobq", "type": "module", "exports": "./src/queue.js" }' > package.json
cat > src/queue.js <<'Y'
const jobs = [];

// A job is { id: number, name: string }.
export function add(name) {
  const job = { id: jobs.length + 1, name };
  jobs.push(job);
  return job;
}

// TODO: retry failed jobs
export function run(handler) {
  while (jobs.length) handler(jobs.shift());
}
Y
