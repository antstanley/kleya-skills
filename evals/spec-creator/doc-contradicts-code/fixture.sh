. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
mkdir docs
echo "Autosave runs 500 ms after the last keystroke." > docs/autosave.md
cat > apps/editor/autosave.js <<Y
import { saveEntry } from "./store.js";

let timer;
export function onKeystroke(db, entry) {
  clearTimeout(timer);
  timer = setTimeout(() => saveEntry(db, entry), 2000);
}
Y
