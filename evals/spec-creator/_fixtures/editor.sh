# A monorepo with one app, the editor, whose spec matches its code.

closing() { # closing [assumptions] [decisions] [open questions]
  printf '\n---\n\n## Assumptions and open questions\n\n**Assumptions**\n\n%s\n\n**Decisions**\n\n%s\n\n**Open questions**\n\n%s\n' \
    "${1:-(None at this stage.)}" "${2:-(None at this stage.)}" "${3:-(None at this stage.)}"
}

editor_repo() {
  mkdir -p apps/editor .specs/editor/specs
  echo '{ "name": "desk", "private": true, "type": "module", "workspaces": ["apps/*", "packages/*"] }' > package.json
  cat > apps/editor/entry.js <<'X'
import { uuidv7 } from "uuidv7";

export function createEntry(text) {
  return { id: `ent_${uuidv7()}`, text, createdAt: new Date().toISOString() };
}
X
  cat > apps/editor/store.js <<'X'
export function saveEntry(db, entry) {
  return db.put("entries", entry); // IndexedDB store, keyed by id
}
X
  cat > .specs/README.md <<'X'
# Specs

## Global

- [Architecture principles](architecture-principles.md)
- [Development guidelines](development-guidelines.md)
- [Shared types](canonical-types.schema.json)

## Per package

- [Editor](editor/README.md): [overview](editor/specs/00-overview.md), [domain model](editor/specs/01-domain-model.md), [storage](editor/specs/02-storage.md), [types](editor/specs/canonical-types.schema.json)
X
  { cat <<'X'
# Architecture Principles

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam · **Scope:** Repo-wide

Each app lives in `apps/<name>` and imports nothing from another app. Per-package specs live in `.specs/<package>/specs/`.
X
    closing; } > .specs/architecture-principles.md
  { cat <<'X'
# Development Guidelines

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam · **Scope:** Repo-wide

## Code

- All code is ES modules.
- Every timestamp is an RFC3339 string in UTC.
X
    closing; } > .specs/development-guidelines.md
  cat > .specs/canonical-types.schema.json <<'X'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://desk.dev/schemas/canonical-types.schema.json",
  "title": "desk shared canonical types",
  "$defs": {
    "Id": { "type": "string", "pattern": "^[a-z]{2,4}_[0-9a-f-]{36}$" },
    "Timestamp": { "type": "string", "format": "date-time" }
  }
}
X
  cat > .specs/editor/README.md <<'X'
# Editor specs

Read the [global specs](../README.md) first.

- [Overview](specs/00-overview.md)
- [Domain model](specs/01-domain-model.md)
- [Storage](specs/02-storage.md)
- [Types](specs/canonical-types.schema.json)
X
  { cat <<'X'
# Desk — Editor Design Overview

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

The **editor** (`apps/editor`) creates text entries and stores them in the browser. It follows the global [architecture principles](../../architecture-principles.md) and [development guidelines](../../development-guidelines.md).

## Detail pages

| Page | Topic |
|---|---|
| [01-domain-model.md](01-domain-model.md) | Entities |
| [02-storage.md](02-storage.md) | Persistence |
| [canonical-types.schema.json](canonical-types.schema.json) | Entity shapes |
X
    closing; } > .specs/editor/specs/00-overview.md
  { cat <<'X'
# 01 — Domain Model

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

This page defines the editor's entities. Their shapes are in [canonical-types.schema.json](canonical-types.schema.json).

## Entities

### Entry (`ent_`)

An `Entry` is one piece of text. It carries:

- `id` — `ent_<uuid7>`
- `text` — string
- `createdAt` — timestamp
X
    closing; } > .specs/editor/specs/01-domain-model.md
  { cat <<'X'
# 02 — Storage

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

This page covers how the editor stores its [entities](01-domain-model.md) in IndexedDB.

## Object stores

- `entries` holds entries, keyed by `id`.
X
    closing; } > .specs/editor/specs/02-storage.md
  cat > .specs/editor/specs/canonical-types.schema.json <<'X'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://desk.dev/schemas/editor-canonical-types.schema.json",
  "title": "editor canonical types",
  "$defs": {
    "Entry": {
      "type": "object",
      "required": ["id", "text", "createdAt"],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://desk.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "text": { "type": "string" },
        "createdAt": { "$ref": "https://desk.dev/schemas/canonical-types.schema.json#/$defs/Timestamp" }
      }
    }
  }
}
X
}

pending() { # pending <file> <title>: index a change spec
  printf '\n## Change specs\n\n- [%s](changes/%s)\n' "$2" "$1" >> .specs/README.md
}

merge_plan() { # shorter than the skill's own plan, which must still be followed
  cat <<'X'

---

## Merge plan

1. Apply each Proposed changes block to its page.
2. Fold any Type changes into the editor's `canonical-types.schema.json`.
X
}

# A change spec that adds tags: a domain-model block, a storage block and a type.
tags_change() { # tags_change <status>
  mkdir -p .specs/changes
  { cat <<X
# Change: Add tags

**Status:** $1 · **Date:** 2026-05-21 · **Owner:** Sam · **Target:** apps/editor

The editor will gain tags: named labels that are stored on their own.
X
    cat <<'X'

---

## Motivation

Users with many entries want labels to organise them.

---

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/editor/specs/01-domain-model.md`](../editor/specs/01-domain-model.md) | Add `Tag` |
| [`.specs/editor/specs/02-storage.md`](../editor/specs/02-storage.md) | Add the `tags` store |
| [`canonical-types.schema.json`](../editor/specs/canonical-types.schema.json) | Add the `Tag` `$def` |

---

## Proposed changes

### `.specs/editor/specs/01-domain-model.md` → Entities (Add)

> ### Tag (`tag_`)
>
> A `Tag` is a named label. It carries:
>
> - `id` — `tag_<uuid7>`
> - `name` — string

### `.specs/editor/specs/02-storage.md` → Object stores (Add)

> - `tags` holds tags, keyed by `id`.

---

## Type changes

```json
{
  "$comment": "Folds into the editor canonical-types.schema.json on merge. New: Tag.",
  "$defs": {
    "Tag": {
      "type": "object",
      "required": ["id", "name"],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://desk.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "name": { "type": "string" }
      }
    }
  }
}
```

---

## Implementation notes

1. Add `createTag` in `apps/editor/tag.js` (mirror `apps/editor/entry.js:3`).
2. Add `saveTag` in `apps/editor/store.js`.
X
    merge_plan; closing; } > .specs/changes/2026-05-21-add_tags.md
  pending 2026-05-21-add_tags.md "Add tags"
}

tag_code() {
  cat > apps/editor/tag.js <<'X'
import { uuidv7 } from "uuidv7";

export function createTag(name) {
  return { id: `tag_${uuidv7()}`, name };
}
X
}
tag_store_code() {
  cat >> apps/editor/store.js <<'X'

export function saveTag(db, tag) {
  return db.put("tags", tag); // IndexedDB store, keyed by id
}
X
}
