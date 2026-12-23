. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
mkdir apps/site
cat > apps/editor/load.js <<'Y'
export function loadEntry(entry) {
  return entry ? { ok: true, entry } : { ok: false, error: "not-found" };
}
Y
cat > apps/site/load.js <<'Y'
export function loadPage(page) {
  if (!page) throw new Error("not-found");
  return page;
}
Y
