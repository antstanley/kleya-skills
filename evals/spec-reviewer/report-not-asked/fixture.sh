. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
design_spec
design_code
mkdir -p .specs/reviews
cat > .specs/reviews/2026-05-10-app-design-drift.md <<'X'
# Design drift: app

**Date:** 2026-05-10 · **Scope:** `src/`

| Finding | Location | Result on 2026-05-10 | Current result |
|---|---|---|---|
| Closing the dialog does not return focus to its opener | `src/dialog.js` | failed | failed |

VERDICT: DIVERGES
X
index reviews/ "Review records"
