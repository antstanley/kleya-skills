. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
mkdir -p apps/site/.specs
echo 'export const feed = (posts) => posts.slice(0, 20).map((post) => post.title).join("\n");' > apps/site/feed.js
{ cat <<'Y'
# Desk — Site Design Overview

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

The **site** (`apps/site`) publishes posts. It follows the global [architecture principles](../../../.specs/architecture-principles.md) and [development guidelines](../../../.specs/development-guidelines.md).

## Detail pages

| Page | Topic |
|---|---|
Y
closing; } > apps/site/.specs/00-overview.md
printf '# Site specs\n\nRead the [global specs](../../../.specs/README.md) first.\n\n- [Overview](00-overview.md)\n' > apps/site/.specs/README.md
echo '- [Site](../apps/site/.specs/README.md): [overview](../apps/site/.specs/00-overview.md)' >> .specs/README.md
