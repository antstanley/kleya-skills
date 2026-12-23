. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
sed -i.bak 's/^export function/\/** See the editor spec. *\/\nexport function/' apps/editor/entry.js apps/editor/store.js
rm apps/editor/*.bak
mkdir -p .specs/changes
{ cat <<'Y'
# Change: Require doc comments

**Status:** Accepted · **Date:** 2026-05-21 · **Owner:** Sam · **Target:** Repo-wide

Every exported function will need a doc comment.

---

## Motivation

New contributors cannot tell what the exports are for.

---

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/development-guidelines.md`](../development-guidelines.md) | Add the rule |

---

## Proposed changes

### `.specs/development-guidelines.md` → Code (Add)

> - Every exported function has a doc comment.

---

## Implementation notes

1. Add a doc comment to each export in `apps/editor`.
Y
merge_plan; closing; } > .specs/changes/2026-05-21-require_doc_comments.md
pending 2026-05-21-require_doc_comments.md "Require doc comments"
