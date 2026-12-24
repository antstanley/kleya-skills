# The editor monorepo plus apps/journal, which is specified but not built.
. "$(dirname "${BASH_SOURCE[0]}")/editor.sh"

journal_spec() { # journal_spec <status>
  mkdir -p .specs/journal/specs
  { cat <<X
# Desk — Journal Design Overview

**Status:** $1 · **Date:** 2026-05-01 · **Owner:** Sam

The **journal** (\`apps/journal\`) keeps one entry per day in the browser. No code exists yet; this spec is the target. It follows the global [architecture principles](../../architecture-principles.md) and [development guidelines](../../development-guidelines.md).

## Detail pages

| Page | Topic |
|---|---|
| [01-domain-model.md](01-domain-model.md) | Entities and storage |
| [canonical-types.schema.json](canonical-types.schema.json) | Entity shapes |
X
    closing "" "" "- *Sync.* Do entries sync between a user's devices?"; } > .specs/journal/specs/00-overview.md
  { cat <<X
# 01 — Domain Model

**Status:** $1 · **Date:** 2026-05-01 · **Owner:** Sam

This page defines the journal's entities. Their shapes are in [canonical-types.schema.json](canonical-types.schema.json).

## Entities

### Day (\`day_\`)

A \`Day\` is one day's entry. It carries:

- \`id\` — \`day_<uuid7>\`
- \`date\` — \`YYYY-MM-DD\`
- \`text\` — string

## Storage

The IndexedDB store \`days\` holds days, keyed by \`date\`.
X
    closing "" "- *Store key.* **\`date\`.** There is one entry per day, so the date is already unique."; } > .specs/journal/specs/01-domain-model.md
  cat > .specs/journal/specs/canonical-types.schema.json <<'X'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://desk.dev/schemas/journal-canonical-types.schema.json",
  "title": "journal canonical types",
  "$defs": {
    "Day": {
      "type": "object",
      "required": ["id", "date", "text"],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://desk.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "date": { "type": "string", "format": "date" },
        "text": { "type": "string" }
      }
    }
  }
}
X
  cat > .specs/journal/README.md <<'X'
# Journal specs

Read the [global specs](../README.md) first.

- [Overview](specs/00-overview.md)
- [Domain model](specs/01-domain-model.md)
- [Types](specs/canonical-types.schema.json)
X
  echo '- [Journal](journal/README.md): [overview](journal/specs/00-overview.md), [domain model](journal/specs/01-domain-model.md), [types](journal/specs/canonical-types.schema.json)' >> .specs/README.md
}

journal_mood_change() { # a change spec for the unbuilt journal
  mkdir -p .specs/changes
  { cat <<'X'
# Change: Add mood

**Status:** Proposed · **Date:** 2026-05-21 · **Owner:** Sam · **Target:** apps/journal

A `Day` will gain an optional mood.

## Motivation

Users want to look back at how they felt.

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/journal/specs/01-domain-model.md`](../journal/specs/01-domain-model.md) | Add `mood` to `Day` |
| [`canonical-types.schema.json`](../journal/specs/canonical-types.schema.json) | Add `mood` to `Day` |

## Proposed changes

### `.specs/journal/specs/01-domain-model.md` → Entities (Add)

> - `mood` — `good`, `ok` or `bad`; optional

## Type changes

```json
{
  "$comment": "Changed: Day gains the optional mood.",
  "$defs": {
    "Day": {
      "type": "object",
      "required": ["id", "date", "text"],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://desk.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "date": { "type": "string", "format": "date" },
        "text": { "type": "string" },
        "mood": { "enum": ["good", "ok", "bad"] }
      }
    }
  }
}
```
X
    merge_plan; closing; } > .specs/changes/2026-05-21-add_mood.md
  pending 2026-05-21-add_mood.md "Add mood"
}

journal_code() {
  mkdir -p apps/journal
  cat > apps/journal/day.js <<'X'
import { uuidv7 } from "uuidv7";

export function createDay(date, text) {
  return { id: `day_${uuidv7()}`, date, text };
}

export function saveDay(db, day) {
  return db.put("days", day); // IndexedDB store, keyed by date
}
X
}
