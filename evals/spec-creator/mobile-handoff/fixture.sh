. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
mkdir -p src .specs
echo '{ "name": "menu", "type": "module" }' > package.json
echo '<meta name=viewport content="width=device-width"><h1>Menu</h1><a href="/order">Order</a>' > src/index.html
{ cat <<'Y'
# Design Guidelines

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam · **Scope:** Repo-wide

Body text is Inter, 16 px. Every control has visible keyboard focus.
Y
closing; } > .specs/design-guidelines.md
printf '# Specs\n\n- [Design guidelines](design-guidelines.md)\n' > .specs/README.md
