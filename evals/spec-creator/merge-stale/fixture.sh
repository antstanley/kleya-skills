. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
cat > apps/editor/store.js <<'Y'
// IndexedDB store "entries", keyed by id, indexed on createdAt.
export async function saveEntry(db, entry) {
  for (let attempt = 1; ; attempt++) {
    try {
      return await db.put("entries", entry);
    } catch (error) {
      if (attempt === 3) throw error;
    }
  }
}

export function listEntries(db) {
  return db.getAllFromIndex("entries", "createdAt");
}
Y
# The page gained the retry sentence after the change spec quoted it.
sed -i.bak 's/^- `entries` holds.*/- `entries` holds entries, keyed by `id`. A failed write is tried 3 times in all./' .specs/editor/specs/02-storage.md
rm .specs/editor/specs/02-storage.md.bak
mkdir -p .specs/changes
{ cat <<'Y'
# Change: Index entries by date

**Status:** Accepted · **Date:** 2026-05-02 · **Owner:** Sam · **Target:** apps/editor

The `entries` store will gain an index on `createdAt`, so that entries list in date order.

---

## Motivation

Listing entries by date reads the whole store and sorts it.

---

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/editor/specs/02-storage.md`](../editor/specs/02-storage.md) | Describe the index |

---

## Proposed changes

### `.specs/editor/specs/02-storage.md` → Object stores (Modify)

Current text:

> - `entries` holds entries, keyed by `id`.

Becomes:

> - `entries` holds entries, keyed by `id`, with an index on `createdAt`. `listEntries` reads through it.

---

## Implementation notes

1. Add `listEntries` in `apps/editor/store.js`.
Y
merge_plan; closing; } > .specs/changes/2026-05-02-index_entries_by_date.md
pending 2026-05-02-index_entries_by_date.md "Index entries by date"
