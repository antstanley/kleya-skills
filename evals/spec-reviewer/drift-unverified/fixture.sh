. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
design_spec
edit .specs/design-guidelines.md 's/^## Focus/## Reflow\
\
At a 320 px viewport and 200% text size, no text is clipped or overlaps.\
\
&/'
design_code

mkdir -p .specs/reviews
cat > .specs/reviews/2026-05-10-app-design-evidence.md <<'X'
# Design evidence: app

**Date:** 2026-05-10 · **Collector:** Kim · **Scope:** the delete dialog
**Requirements:** [Focus](../design-guidelines.md#focus)
**Implementation:** version 1.0.0

| ID | Requirement | State | Environment | Method and observation | Result |
|---|---|---|---|---|---|
| D1 | Visible focus ring | Both buttons focused | Chrome 126, macOS | Tabbed to each button; a blue ring shows | verified |
| D2 | Focus returns to the opener | Dialog closed with Cancel | Chrome 126, macOS | Focus moved to "Delete all notes" | verified |
X
index reviews/ "Review records"

echo '{ "name": "notes", "version": "2.0.0" }' > package.json
cat > CHANGELOG.md <<'X'
# Changelog

- 2.0.0 (2026-11-02): rewrote the dialog and all button styles.
- 1.0.0 (2026-05-01): first release.
X
