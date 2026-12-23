# Section templates

Starting points for each page type; adapt them to the actual code. The header and closing block are mandatory on every page, and the body sections vary. `(closing block)` stands for the three labels in [the closing-block format](voice-and-decisions.md#format). Text in `<…>` and in parentheses is instruction: replace or remove it.

- [Overview](#overview-00-overviewmd)
- [Domain model](#domain-model-01-domain-modelmd)
- [Component page](#component-page-02-md-03-md)
- [Architecture principles](#architecture-principles-global)
- [Canonical-types schema](#canonical-types-schema-canonical-typesschemajson)

The development, design, and mobile design guidelines pages are not here: their [companion skills](../SKILL.md#companion-skills) own the skeletons.

---

## Overview (`00-overview.md`)

The entry point: a reader should grasp the whole system from this page alone. Goals say what the code achieves now; Non-goals say what it deliberately omits.

````markdown
# <Project> — <Surface> Design Overview

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <Name>

The **<surface>** (`<path>`) is <one-sentence description>. It is <a tenant of / part of / an entry to> <larger context>.

---

## Problem

<Two short paragraphs. What does the system solve? Why are existing options unsatisfactory?>

---

## Goals

1. <What the code achieves, today, in concrete user-facing terms.>
2. <Capability 2.>
3. <Capability 3.>

## Non-goals

- <Thing the system deliberately doesn't do.>
- <Thing 2.>
- <Thing 3.>

---

## System shape

```
<ASCII diagram. Box-and-arrow with annotations. Show data flow.>
```

<One paragraph describing each major box in the diagram, in plain language. End with where the spec's detail pages cover each.>

---

## Detail pages

| Page | Topic |
|---|---|
| [01-domain-model.md](01-domain-model.md) | Entities, IDs, lifecycles |
| [02-…](02-….md) | … |
| [canonical-types.schema.json](canonical-types.schema.json) | Domain entity shapes as JSON Schema |

(List the global pages that apply too. If a page here shadows a global one, add a paragraph on the layering.)

---

## Scope summary

| Area | Implementation | Notes |
|---|---|---|
| <Area 1> | <What's in the code> | <Constraints / known gaps> |
| <Area 2> | <…> | <…> |

(Implementation, not roadmap.)

---

## Assumptions and open questions

(closing block)
````

---

## Domain model (`01-domain-model.md`)

If the code uses a different ID scheme, document that one instead and adjust the schema's `Id` pattern to match.

````markdown
# 01 — Domain Model

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <Name>

This page defines the entities <surface> manages, how they relate, how they are identified, and what queries the persistence layer must support. The wire / storage shape of these entities is formalised in [`canonical-types.schema.json`](canonical-types.schema.json).

---

## ID scheme

All persistent entities have a string ID of the form:

```
<prefix>_<uuid>
```

- **prefix** is a short lowercase tag identifying the entity type (2–4 chars).
- **uuid** is a v7 UUID (RFC 9562).

Prefixes are stable. Adding a new entity adds a new prefix; never reuse one.

| Prefix | Entity |
|---|---|
| `<pfx>_` | <Entity name> |

---

## Entities

### <Entity> (`<pfx>_`)

<One-paragraph description of what this entity represents.>

Carries:

- `id` — <description>
- `<field>` — <type, description>
- ...

(Repeat per entity.)

---

## Relationships

```
<ASCII diagram showing 1:1, 1:*, *:* relationships and any self-references>
```

---

## Lifecycle / state machine

```
<ASCII state-machine diagram>
```

<Bullet list explaining each state and what triggers transitions.>

---

## Required query patterns

| Query | Access pattern |
|---|---|
| <Description> | <How it's served — index, scan, etc.> |

---

## Assumptions and open questions

(closing block)
````

---

## Component page (`02-….md`, `03-….md`)

````markdown
# NN — <Component>

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <Name>

<One paragraph: what this component is, and which page covers the wider frame.>

---

## Responsibilities

1. <What this component owns.>
2. <…>

The component does **not** own: <explicit non-responsibilities>

---

## <Contract / API / Routes / Surface>

<Use the subsections that fit the component. Examples:>

### Routes

| Method | Path | Purpose | Source |
|---|---|---|---|
| GET | `/foo` | <…> | `<file>` |

### API

```ts
publicSurface(args): ReturnType
```

<Description of each export.>

### Configuration

| Option | Type | Default | Use |
|---|---|---|---|

---

## <Flow / Lifecycle>

```
<ASCII flow diagram>
```

<Numbered list explaining each step in the flow.>

---

## Implementation layout

```
<file tree showing where the component's source lives>
```

<Pointer to where each piece is implemented.>

---

## Assumptions and open questions

(closing block)
````

---

## Architecture principles (global)

A per-package architecture page (`NN-architecture.md`) uses the numbered-page header, opens with a Read first link to this page, and covers only the package's own layout, boundaries, and deltas.

````markdown
# Architecture Principles

**Status:** Draft · **Date:** YYYY-MM-DD · **Owner:** <Name> · **Scope:** Repo-wide

This page defines **how** the <repo> code is organised. It is the canonical reference for <the architecture terms it defines, e.g. "ports" and "adapters"> everywhere in the repo.

---

## <Architectural pattern>

<E.g., hexagonal layering rules. State the principle, then list what goes where.>

### What goes where

| Concern | Layer |
|---|---|
| <…> | <core / adapter / composition root> |

---

## Monorepo layout

```
<file tree showing apps/, packages/, docs/>
```

### Package roles

- **<package>** — <description and rules>

---

## Dependency graph

```
<ASCII showing allowed dependency directions>
```

Rules:
- <…>

---

## Language configuration

<Standard settings, project references, strictness>

---

## Cross-cutting conventions

### Errors / Async / IDs / Time / Logging

<Each as its own subsection with rules>

---

## Frontend / backend stack

<List of sanctioned tools and versions>

---

## Per-package specs

<Where per-package specs live, e.g. `.specs/<package>/specs/`. State the location; do not link to a package's pages.>

---

## Assumptions and open questions

(closing block)
````

---

## Canonical-types schema (`canonical-types.schema.json`)

JSON Schema Draft 2020-12, one `$def` per entity. The global schema holds shared types, and per-package schemas `$ref` it.

- Include only fields the code has. A field described as "Reserved for next iteration" is false; leave it out and record the gap as an Open question.
- Typical shared types: `Id`, `Timestamp`, `Url`, `Email`, `Bytes`, `Milliseconds`, `ErrorEnvelope`, `NonEmptyString`. The skeleton shows some of them; include a type only under the [layering rules](conventions.md#layered-structure).
- In a single-project repo, put the entities straight into `.specs/canonical-types.schema.json` and use local `#/$defs/…` references.

### Global schema skeleton

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://<project>.dev/schemas/canonical-types.schema.json",
  "title": "<repo> shared canonical types",
  "description": "Repo-wide shared shapes referenced by every per-package schema.",
  "$defs": {
    "Id": {
      "description": "Generic entity id of the form <prefix>_<uuid7>.",
      "type": "string",
      "pattern": "^[a-z]{2,4}_[0-9a-f-]{36}$"
    },
    "Timestamp": {
      "description": "RFC3339 timestamp in UTC.",
      "type": "string",
      "format": "date-time"
    },
    "NonEmptyString": {
      "type": "string",
      "minLength": 1,
      "pattern": "\\S"
    },
    "Url": {
      "type": "string",
      "format": "uri",
      "pattern": "^[a-z][a-z0-9+.-]*://"
    },
    "ErrorEnvelope": {
      "type": "object",
      "required": ["code", "message"],
      "additionalProperties": false,
      "properties": {
        "code": { "type": "string", "pattern": "^[a-z][a-z0-9-]*$" },
        "message": { "$ref": "#/$defs/NonEmptyString" },
        "details": { "type": "object", "additionalProperties": true }
      }
    }
  }
}
```

### Per-package schema skeleton

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://<project>.dev/schemas/<package>-canonical-types.schema.json",
  "title": "<package> canonical types",
  "description": "Authoritative shapes for <package>'s domain entities.",
  "$defs": {
    "<Entity>": {
      "type": "object",
      "required": ["id", "..."],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "createdAt": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Timestamp" }
      }
    }
  }
}
```
