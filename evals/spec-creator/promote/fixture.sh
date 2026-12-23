. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
mkdir -p packages/ui
echo 'export { Button } from "./button.js";' > packages/ui/index.js
echo 'export const Button = "button";' > packages/ui/button.js
echo 'export { Button } from "../../packages/ui/index.js"; // toolbar' > apps/editor/toolbar.js
{ cat <<'Y'
# 03 — UI

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

This page covers the shared UI package and how the editor uses it.

## Component contract

- Each component of `packages/ui` lives in its own file.
- `packages/ui/index.js` re-exports every component by name.

## Toolbar

The editor's toolbar uses `Button`.
Y
closing; } > .specs/editor/specs/03-ui.md
sed -i.bak 's/^| \[02-storage.*/&\n| [03-ui.md](03-ui.md) | UI |/' .specs/editor/specs/00-overview.md
sed -i.bak 's/^- \[Storage.*/&\n- [UI](specs\/03-ui.md)/' .specs/editor/README.md
sed -i.bak 's/\[types\](editor/[UI](editor\/specs\/03-ui.md), &/' .specs/README.md
find .specs -name '*.bak' -exec rm {} +
