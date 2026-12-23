. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
index design-guidelines.md "Design guidelines"
page .specs/design-guidelines.md "Design guidelines" <<'X'
These rules are adopted for the styles in `src/`.

## Tokens

- `src/tokens.css` declares every color, as `--color-text` (`#111827`) and `--color-surface` (`#ffffff`).
- `src/styles.css` uses those tokens and has no literal colors.
X
mkdir -p src
echo ':root { --color-text: #111827; --color-surface: #ffffff; }' > src/tokens.css
echo 'body { color: var(--color-text); background: var(--color-surface); }' > src/styles.css
echo '<!doctype html><html lang="en"><title>Notes</title><link rel="stylesheet" href="tokens.css"><link rel="stylesheet" href="styles.css"><body>Notes</body></html>' > src/index.html
