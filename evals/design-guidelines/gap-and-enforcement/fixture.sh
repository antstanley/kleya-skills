. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p src scripts
printf '{ "name": "desk", "type": "module", "scripts": { "check:contrast": "node scripts/contrast.js" } }\n' > package.json
cat > src/theme.css <<'X'
:root { --surface: #ffffff; --text: #1a1a1a; }
:focus-visible { outline: 2px solid var(--text); }
@media (prefers-reduced-motion: reduce) { * { transition: none; } }
X
cat > src/dialog.js <<'X'
export function openDialog(el) { el.hidden = false; el.querySelector("button").focus(); }
export function closeDialog(el) { el.hidden = true; document.body.focus(); }
X
cat > scripts/contrast.js <<'X'
// Fails if --text on --surface in src/theme.css is below 4.5:1.
import { readFileSync } from "node:fs";
const css = readFileSync("src/theme.css", "utf8");
const lum = (name) => {
  const hex = css.match(new RegExp(`--${name}: #(\\w{6})`))[1];
  const [r, g, b] = [0, 2, 4].map((i) => parseInt(hex.slice(i, i + 2), 16) / 255)
    .map((c) => (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4));
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
};
const [hi, lo] = [lum("text"), lum("surface")].sort((a, b) => b - a);
if ((hi + 0.05) / (lo + 0.05) < 4.5) process.exit(1);
X
