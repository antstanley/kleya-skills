. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
index mobile-design-guidelines.md "Mobile design guidelines"
page .specs/mobile-design-guidelines.md "Mobile design guidelines" "Buttons are 32 px high today." <<'X'
These rules are adopted for the web app in `src/`.

## Touch targets

Every button is at least 48 px high.
X
design_code
edit src/styles.css 's/^button { .*/button { font: inherit; box-sizing: border-box; height: 32px; }/'
