# Change specs

How to write and merge a change spec: a single document proposing a delta to pages that are built or `Locked`. An unbuilt `Draft` never gets one: [edit it directly](../SKILL.md#iterating-on-an-unbuilt-spec). Assumes the canonical [conventions](conventions.md).

## How a change spec differs from a canonical spec

| Aspect | Canonical spec | Change spec |
|---|---|---|
| Subject | What exists now, or the agreed target | What will change |
| Shape | Directory of pages plus a schema sidecar | One markdown document, schema fragment inline |
| Voice | Present ("the editor exposes…") | Future or imperative ("the editor will expose…", "add…"), except inside `Proposed changes` blocks, which use canonical present-tense voice |
| Location | `.specs/`, `.specs/<package>/specs/`, or co-located | `.specs/changes/`; `.specs/changes/merged/` once merged |
| Naming | `NN-name.md` or `name.md`, kebab-case | `YYYY-MM-DD-short_snake_case_title.md` |
| Status | `Draft` → `Locked` (optional, before building) → `Implemented` → `Deprecated` | `Proposed` → `Accepted` → `Implemented` → `Merged` |
| Unbuilt behaviour | Only in the closing block | Throughout the body |

- The filename date is the day the change spec was first drafted. It never changes.
- Write one change spec per coherent change. Three unrelated changes are three files.

## Status lifecycle

| Status | Meaning |
|---|---|
| `Proposed` | Drafted, awaiting agreement. The default for a new change spec. |
| `Accepted` | Agreed; ready to implement. |
| `Implemented` | The code has shipped; the canonical spec has not been updated yet. |
| `Merged` | Folded into the canonical spec and moved to `changes/merged/`. Terminal. |

Delete a rejected change spec; version control keeps the record.

## Writing a change spec

1. **Read the base.** Read every canonical page the change touches, end to end, and the canonical schema. If no canonical spec covers the target, there is nothing for the change to be a delta to: write nothing, tell the user, and ask whether to write the canonical spec first. If every page it touches is an unbuilt `Draft`, stop: this is not a change spec.
2. **Fill in the [document structure](#document-structure).** Point at canonical sections by path and heading; do not reproduce the surrounding content.
3. **State the design plainly.** Undecided parts go in Open questions, not in the body as hedged sentences.
4. **Index it** in the **Change specs** section of `.specs/README.md`: a list of pending change specs, plus a pointer to `.specs/changes/merged/` for history. Add the section if it is missing.
5. **Check it.** Run the [change-spec checklist](checklist.md#change-specs), then have `spec-reviewer` review it against the canonical spec (its R1 form) before presenting it. You wrote it, so start a new agent for the review if you can, and give it the message in that skill's Step 3 with `FIX: YES BUT DO NOT COMMIT`. It fixes what it can. Do not redo its work; present the change spec, and list anything still open.

## Document structure

Keep this section order. Drop a section that does not apply, such as `Type changes` when no entity changes.

````markdown
# Change: <Human-readable title>

**Status:** Proposed · **Date:** YYYY-MM-DD · **Owner:** <Name> · **Target:** <canonical scope, e.g. apps/editor or Repo-wide>

<One paragraph: what changes and why, in plain language. The shape of the change should be clear from this alone.>

---

## Motivation

<The gap, requirement, or problem that drives the change. Two short paragraphs. The only section that argues for the change.>

---

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/editor/specs/01-domain-model.md`](../editor/specs/01-domain-model.md) | Add `Tag`; add `tagIds` to `Entry`; relate the two |
| [`.specs/editor/specs/04-persistence.md`](../editor/specs/04-persistence.md) | New `tags` object store and index |
| [`canonical-types.schema.json`](../editor/specs/canonical-types.schema.json) | Add `Tag` `$def`; add `tagIds` to `Entry` |

<Links resolve from `.specs/changes/`: `../editor/specs/…` for a per-package page, `../foo.md` for a global one. If the change adds a new canonical page, say so here: "Adds `.specs/editor/specs/06-tagging.md`".>

---

## Proposed changes

<At least one block per affected markdown page; Type changes covers the schema. The heading names the exact page and section, marked Add, Modify, or Remove. The quoted text reads as it should once merged, so that merging is a copy. A Modify or Remove block first quotes the current text that it replaces or deletes, so a reviewer can tell when the canonical page has moved on.>

### `.specs/editor/specs/01-domain-model.md` → Entities (Add)

> A `Tag` (`tag_`) is a user-defined label applied to entries. It carries:
> - `id` — `tag_<uuid7>`
> - `name` — non-empty string, unique per workspace
> - `createdAt` — timestamp

### `.specs/editor/specs/01-domain-model.md` → Relationships (Modify)

Current text:

> `Entry *—1* Workspace`: an entry belongs to one workspace.

Becomes:

> `Entry *—1* Workspace`: an entry belongs to one workspace.
> `Entry *—* Tag`: an entry references many tags by id; a tag applies to many entries.

<…then `Entry` gaining `tagIds`, and the `tags` store in `04-persistence.md`.>

---

## Type changes

<Inline JSON Schema fragment with only the new or changed `$defs`, following the canonical schema's conventions: Draft 2020-12, `$ref` to the global shared types. Show a modified entity in full, with its new shape, and name the changed fields in `$comment` or in its Proposed changes block.>

```json
{
  "$comment": "Folds into the apps/editor canonical-types.schema.json on merge. New: Tag. Changed: Entry gains tagIds.",
  "$defs": {
    "Tag": {
      "type": "object",
      "required": ["id", "name", "createdAt"],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "name": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/NonEmptyString" },
        "createdAt": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Timestamp" }
      }
    },
    "Entry": {
      "type": "object",
      "required": ["id", "createdAt", "tagIds"],
      "additionalProperties": false,
      "properties": {
        "id": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Id" },
        "createdAt": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Timestamp" },
        "tagIds": {
          "type": "array",
          "items": { "$ref": "https://<project>.dev/schemas/canonical-types.schema.json#/$defs/Id" }
        }
      }
    }
  }
}
```

---

## Implementation notes

<What an implementing agent needs beyond the canonical spec and the blocks above: code entry points as `file:line`, the order of changes, migrations, and references such as RFCs, tickets, or upstream docs. Pointers, not a tutorial.>

1. Add the `tags` store in `src/db/schema.ts` (bump the version, extend `onupgradeneeded`).
2. Add the `Tag` type and parser in `src/domain/tag.ts` (mirror `src/domain/entry.ts:12`).
3. Wire the tag picker into the editor toolbar at `src/ui/Toolbar.svelte:40`.

---

## Merge plan

<The steps below, made specific to this change.>

1. Apply each Proposed changes block to its canonical page, and set that page's `**Date:**` to the merge date.
2. Fold the Type changes `$defs` into the canonical `canonical-types.schema.json`.
3. Create any new page named in Affected spec pages, and index it in `.specs/README.md`.
4. In this file, set `**Status:**` to `Merged` and add `**Merged:** YYYY-MM-DD` to the header.
5. Move this file to `.specs/changes/merged/` and add one `../` to each of its relative links (`../editor/…` becomes `../../editor/…`).
6. Remove this file from the pending list in `.specs/README.md`, keeping the pointer to `changes/merged/`.

---

## Assumptions and open questions

<Standard closing block. Decisions record choices about the change itself; Open questions are what still blocks acceptance or implementation.>
````

## Merging a change spec

When the user says the change has shipped ("we implemented the tagging change, merge the spec"):

1. **Confirm that it shipped.** Have `spec-reviewer` check the change spec against the code (R3), or trace each change to the code yourself if it is not installed. If anything is missing, report the gaps, leave the status alone, and stop. Otherwise set `Status` to `Implemented`.
2. **Confirm that it still fits.** Have `spec-reviewer` check it against the canonical spec (R1), and resolve any inconsistency in the change spec before merging.
3. **Work through the change spec's `Merge plan`.** The Proposed changes blocks are the source of truth for the canonical edits. If the plan omits a step from the template above, do that step too. Apply blocks that target a guidelines page as written; do not rerun the skill that owns the page.
4. **Verify**: every block landed on its page, the schema is still valid, links to and from the moved file resolve, and `.specs/README.md` is up to date.
