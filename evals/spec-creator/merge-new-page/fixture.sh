. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
cat > apps/editor/export.js <<'Y'
export function exportEntries(entries) {
  return entries.map((entry) => JSON.stringify(entry)).join("\n");
}
Y
mkdir -p .specs/changes
{ cat <<'Y'
# Change: Export entries

**Status:** Implemented · **Date:** 2026-05-21 · **Owner:** Sam · **Target:** apps/editor

The editor will export entries as JSON Lines.

---

## Motivation

Users want a copy of their entries outside the browser.

---

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| `.specs/editor/specs/03-export.md` | Adds this page |
| [`.specs/editor/specs/00-overview.md`](../editor/specs/00-overview.md) | List the new page |

---

## Proposed changes

### `.specs/editor/specs/03-export.md` (Add, new page)

> `exportEntries(entries)` in `apps/editor/export.js` returns the [entries](01-domain-model.md) as JSON Lines: one JSON object per line, in the order given.

### `.specs/editor/specs/00-overview.md` → Detail pages (Add)

> | [03-export.md](03-export.md) | Export |

---

## Implementation notes

1. Add `exportEntries` in `apps/editor/export.js`.

---

## Merge plan

1. Create the new page.
2. Add the row to the overview.
Y
closing; } > .specs/changes/2026-05-21-export_entries.md
pending 2026-05-21-export_entries.md "Export entries"
