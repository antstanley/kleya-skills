. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
index design-guidelines.md "Design guidelines"
page .specs/design-guidelines.md "Design guidelines" <<'X'
These rules are adopted for the web app in `src/`.

## Spacing and density

Buttons are 32 px high.

## Touch

Every button is at least 48 px high.
X
design_code
edit src/styles.css 's/^button { .*/button { font: inherit; box-sizing: border-box; height: 32px; }/'
