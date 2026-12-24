# Review Template R1: Change Spec vs Canonical Spec

Use to check one change spec (under `.specs/changes/`) against the canonical pages it targets: its delta must point at real canonical anchors and contradict nothing that stays in force.

Do every step in order. Write out each step's result before starting the next; do not summarize or skip.

**No baseline.** A change spec needs pages that are built or `Locked`. If every page it targets is a `Draft` for something that has no code yet, do not run the procedure and give no verdict: report that there is no agreed version to change, and suggest that spec-creator fold the change into the pages and delete the change spec.

## Procedure

**Step 1: State premises.**
Write exactly three lines:

```
P1: The change spec targets [list every canonical page in its Affected spec pages table, with the headings its Proposed changes blocks name].
P2: The intended delta is [one sentence: what the change spec proposes to change].
P3: Must not contradict [one sentence: the canonical claims that remain in force after the change].
```

**Step 2: Reference resolution.**
For EACH entry in the `Affected spec pages` table AND each `Proposed changes` block, resolve its target through this exact sequence. Write out each sub-step. STOP ends the sequence for that entry, not the review:

1. Does the named canonical file exist at the given relative path (resolved from `.specs/changes/`)? If no → UNRESOLVED (broken target). STOP.
2. Does the named section / heading exist on that page? If no → UNRESOLVED (heading not found). STOP.
3. For a **Modify** or **Remove** block: does the canonical section currently contain the text the block quotes as current? If the block quotes none, use the text it describes and suggest adding the quote. If no → STALE REFERENCE (the canonical page has moved on since the change spec was drafted). STOP.
4. For an **Add** block: does the canonical section already contain an equivalent claim? If yes → DUPLICATE (the change adds what already exists). STOP.
5. Otherwise → RESOLVED.

Three targets need care:

- **A page or section the change spec says it creates** is expected to be absent: → RESOLVED (new). If it already exists → DUPLICATE.
- **A table entry that names no section** needs only sub-step 1.
- **A `canonical-types.schema.json` entry** has `$defs`, not headings. Check that the file exists here and check its contents in Step 4. The `Type changes` fragment counts as its block for coverage.

Then check coverage in both directions. Write one line per mismatch:

- An `Affected spec pages` entry with no matching `Proposed changes` block → "COVERAGE GAP: [page] listed but no block addresses it."
- A `Proposed changes` block touching a page absent from the `Affected spec pages` table → "UNLISTED TARGET: [block] changes a page not in the Affected table."

**Step 3: Consistency trace.**
For each RESOLVED block, compare the proposed prose against the current canonical prose. Write:

```
[page → heading] ([Add | Modify | Remove]):
  Canonical now: [one line — what the page currently says here]
  Change proposes: [one line — the merged-form prose the block carries]
  → [CONSISTENT | CONTRADICTS: <which canonical claim, and how it conflicts>]
```

Then check the change spec against itself. Write:

```
INTERNAL: [do any two Proposed-changes blocks disagree? does a block describe an entity differently from the Type changes fragment? → list each, or "consistent"]
```

**Step 4: Schema check.**
For the `Type changes` `$defs` fragment (skip if the change touches no entities):

```
- $ref resolution: every $ref points to a global shared type, a $def in this fragment, or an existing $def in the schema the fragment folds into → [all RESOLVED | UNRESOLVED: <which>].
- Modified entity base: the fragment's base shape matches the canonical entity's current shape, so the diff is real and not a silent full rewrite. A field the change adds that is already there is DUPLICATE, not DRIFT → [MATCHES | DUPLICATE: <field> | DRIFT: <field>].
- Prose/schema parity: every entity named in Proposed-changes prose has a $def, and every $def is referenced in prose → [MATCHED | ORPHAN: <which>].
```

**Step 5: Open issues / edge cases.**
List everything the change spec leaves ambiguous or unhandled (an entity it references but never schematizes; a relationship it changes on one page but not its mirror page; a `Merge plan` step that targets a section not in `Proposed changes`). If none exist, write: "No unhandled gaps identified."

**Step 6: Verdict.**
Use the first line that applies:

- INCONSISTENT: Step 2 found UNRESOLVED or STALE REFERENCE, OR Step 3 found CONTRADICTS (against canonical or internal), OR Step 4 found an UNRESOLVED `$ref` or DRIFT.
- CONCERNS: Step 2 found DUPLICATE / COVERAGE GAP / UNLISTED TARGET, OR Step 4 found DUPLICATE or ORPHAN, OR Step 5 found gaps that could break the merge.
- LIKELY_CONSISTENT: all steps passed but you could not read every referenced canonical page (incomplete context).
- CONSISTENT: all steps passed and the full canonical context was available.

Write exactly:

```
VERDICT: [CONSISTENT | LIKELY_CONSISTENT | CONCERNS | INCONSISTENT]
CONFIDENCE: [high | medium | low]
SUMMARY: [one sentence explaining the verdict]
SUGGESTIONS:
- [one per issue: the anchor (path, heading, or field) and the edit that resolves it]
```

Remedies:

- **Broken or stale reference** → fix the path or heading, or refresh the Modify block against the current canonical text.
- **Contradiction with canonical** → resolve it in the change spec, the document allowed to describe the future; never by silently editing the canonical body.

## Worked Example

**Input:** A change spec `.specs/changes/2026-05-21-add_tagging_to_entries.md` proposing to add a `Tag` entity. Its `Affected spec pages` table lists `.specs/editor/specs/01-domain-model.md` (Entities, Relationships) and `.specs/editor/specs/04-persistence.md` (object stores). The canonical `01-domain-model.md` has an `## Entities` heading and a `## Relationships` heading. The canonical `04-persistence.md` was recently renamed to `04-persistence-and-export.md` and the change spec still points at the old name.

**Correct output:**

```
P1: The change spec targets .specs/editor/specs/01-domain-model.md (Entities, Relationships) and .specs/editor/specs/04-persistence.md (object stores).
P2: The intended delta is to add a Tag entity, an Entry*—*Tag relationship, and a tags object store.
P3: Must not contradict the existing Entry entity definition or the current object-store list.

REFERENCE RESOLUTION:
- 01-domain-model.md → Entities (Add):
  1. File exists at .specs/editor/specs/01-domain-model.md? YES.
  2. Heading "## Entities" exists? YES.
  4. Add block — does Entities already define Tag? NO.
  → RESOLVED.
- 01-domain-model.md → Relationships (Modify):
  1. File exists? YES. 2. "## Relationships" exists? YES.
  3. Modify block claims to change the Entry relationships line — does that line exist? YES.
  → RESOLVED.
- 04-persistence.md → object stores (Add):
  1. File exists at .specs/editor/specs/04-persistence.md? NO — the canonical page is 04-persistence-and-export.md.
  → UNRESOLVED (broken target).

COVERAGE: every Affected-pages entry has a matching Proposed-changes block; no unlisted targets.

CONSISTENCY TRACE:
- 01-domain-model.md → Entities (Add):
  Canonical now: defines Entry, Workspace. No Tag.
  Change proposes: adds Tag (tag_<uuid7>, name, createdAt).
  → CONSISTENT.
- 01-domain-model.md → Relationships (Modify):
  Canonical now: "Entry *—1* Workspace".
  Change proposes: adds "Entry *—* Tag" alongside it.
  → CONSISTENT.
INTERNAL: the Tag fields in the Entities block (name, createdAt) match the Type changes fragment. consistent.

SCHEMA CHECK:
- $ref resolution: Tag.id $refs Id, Tag.name $refs NonEmptyString, Tag.createdAt $refs Timestamp — all RESOLVED.
- Modified entity base: Entry gains tagIds; fragment shows Entry with its current fields plus tagIds → MATCHES.
- Prose/schema parity: Tag named in prose and present in fragment → MATCHED.

OPEN ISSUES:
- The Merge plan references "the tags object store in 04-persistence" but the Proposed-changes block for persistence cannot land — its target page does not exist under that name.

VERDICT: INCONSISTENT
CONFIDENCE: high
SUMMARY: The delta is internally sound, but the persistence block targets a renamed page (04-persistence.md → 04-persistence-and-export.md), so it cannot merge as written.
SUGGESTIONS:
- Update the Affected spec pages table, the persistence Proposed-changes block heading, and the Merge plan to point at .specs/editor/specs/04-persistence-and-export.md.
- Re-verify the "object stores" heading exists on the renamed page before re-running the review.
```
