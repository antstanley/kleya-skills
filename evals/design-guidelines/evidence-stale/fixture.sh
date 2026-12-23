. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index '[Design guidelines](design-guidelines.md)' '[Reviews](reviews/)'
guidelines 'Dates on the home page use 14 px tabular figures.'
printf '.home-date { font: 14px Inter; font-variant-numeric: tabular-nums; }\n' > src/home-date.css
mkdir -p .specs/reviews
cat > .specs/reviews/2026-04-20-home-date-design-evidence.md <<'X'
# Design evidence — home page dates

**Date:** 2026-04-20 · **Collector:** Priya · **Scope:** Home page
**Requirements:** [Design guidelines](../design-guidelines.md)
**Implementation:** build a1b2c3

| ID | Requirement | Result |
|---|---|---|
| D1 | Dates use 14 px tabular figures | verified in Chrome 130; screenshot home-date.png |
X
