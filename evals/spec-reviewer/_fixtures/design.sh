# A one-page web app with design guidelines, for design drift cases.
. "$(dirname "${BASH_SOURCE[0]}")/notes.sh"

design_spec() {
  index design-guidelines.md "Design guidelines"
  page .specs/design-guidelines.md "Design guidelines" "${1:-}" <<'X'
These rules are adopted for the web app in `src/`.

## Typography

Body text uses the `--font-body` token, which is Inter.

## Focus

- Every control shows a visible focus ring.
- Closing a dialog returns focus to the control that opened it.
X
}

design_code() {
  mkdir -p src
  cat > src/index.html <<'X'
<!doctype html>
<html lang="en">
<title>Notes</title>
<link rel="stylesheet" href="styles.css">
<button id="open">Delete all notes</button>
<div id="dialog" role="dialog" aria-modal="true" aria-label="Delete all notes?" hidden>
  <button id="close">Cancel</button>
</div>
<script type="module" src="dialog.js"></script>
</html>
X
  cat > src/styles.css <<'X'
:root { --font-body: Inter, sans-serif; }
body { font-family: var(--font-body); }
button { font: inherit; }
button:focus-visible { outline: 3px solid #1d4ed8; }
X
  cat > src/dialog.js <<'X'
const opener = document.getElementById('open');
const dialog = document.getElementById('dialog');
const close = document.getElementById('close');

opener.onclick = () => { dialog.hidden = false; close.focus(); };
close.onclick = () => { dialog.hidden = true; opener.focus(); };
X
}
