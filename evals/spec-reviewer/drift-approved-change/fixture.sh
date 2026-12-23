. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
design_spec
design_code
edit src/styles.css 's/Inter/Roboto/'
mkdir -p docs/decisions
cat > docs/decisions/2026-06-01-roboto.md <<'X'
# Body text moves from Inter to Roboto

**Status:** Accepted · **Date:** 2026-06-01 · **Approved by:** Sam, owner of the design guidelines

Roboto replaces Inter for all body text, because it covers every script that our users write in.
X
