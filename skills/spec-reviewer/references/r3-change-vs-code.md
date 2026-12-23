# Review Template R3: Change Spec vs Implemented Code

Use to check whether a change spec's proposed delta has shipped, for example before moving its `Status` from `Accepted` to `Implemented`, or before a merge. The change spec is the source of truth for what should exist; the code is checked against it.

Do every step in order. Write out each step's result before starting the next; do not summarize or skip.

## Procedure

**Step 1: State premises.**
Write exactly three lines:

```
P1: The change spec [path] proposes [list the concrete, code-level expectations it implies — new/changed entities and fields, new routes/contracts, migrations, behavior changes].
P2: The implementing code lives in [paths / modules in scope — start from the change spec's Implementation notes].
P3: The question under test: is each proposed change present in the current branch? (Status is Implemented only if all are.)
```

**Step 2: Expectation extraction.**
Build the checklist of code-level expectations from the change spec, drawing on every source it carries. The `Proposed changes` blocks are written in spec voice — translate each into the code change it implies. Write one row per expectation:

```
EXPECTATION [n]: [what the code must do or have — concrete and checkable]
  SOURCE: [Type changes $def | Implementation notes step N | Proposed changes block → page → heading]
```

Pull from every source; the prose alone undercounts the work:

- **Type changes fragment** — every new `$def` is a new type/entity the code must define; every added field on a modified entity is a field the code must carry.
- **Implementation notes** — each `file:line` pointer and each numbered step is a concrete edit the code must show (a new store, a wired-up call site, a migration). Give each its own row.
- **Proposed changes prose** — any behavior, route, contract, or limit the merged-form prose describes is an expectation, even when Implementation notes omit it. For a **Remove** block, the expectation is that the code no longer has the thing.

**Step 3: Implementation resolution.**
For EACH expectation, locate its counterpart in code using this exact sequence. Write out each sub-step. STOP ends the sequence for that expectation, not the review:

1. Is there a symbol (type, field, function, route, store, migration) matching the expectation in the module the Implementation notes name? If yes → compare shape, then STOP.
2. Is it defined elsewhere in the package? Search. If yes → compare shape, then STOP.
3. Is it provided by a dependency or framework (e.g. a route registered via config, a column added by an ORM migration)? If yes → resolve there, then STOP.
4. None of the above → ABSENT.

A matching name proves nothing: compare the shape (fields, including inherited ones; signature; store version; route path) with the proposal.

For a modification, code that still behaves as it did before the change is ABSENT, not DIVERGENT.

For a removal, run the same search and classify the change, not the code: nothing left → PRESENT (the change is in place); partly removed → DIVERGENT; still in place → ABSENT.

Classify each expectation:

```
EXPECTATION [n]: [text]
  → FOUND at [file:line], matches the proposed shape: PRESENT
  → FOUND at [file:line], but [shape / name / call site / migration differs from the proposal]: DIVERGENT — [detail]
  → no counterpart in code: ABSENT
  → required rendered or interaction evidence unavailable: UNVERIFIED — [evidence needed]
```

**Step 4: Status determination.**
Tally the results:

```
PRESENT: [count] · DIVERGENT: [count] · ABSENT: [count]  (of [total] expectations)
```

Add `· UNVERIFIED: [count]` when there are any. Then apply this rubric:

- NONE: no expectation is PRESENT or DIVERGENT. If any is UNVERIFIED, say in SUMMARY that those are unproven, not known to be missing.
- PARTIAL: at least one expectation is PRESENT or DIVERGENT, but not all are PRESENT.
- IMPLEMENTED: every expectation is PRESENT.

**Step 5: Gap list.**
For each expectation that is not PRESENT, write:

```
GAP: [the expectation]
  STATUS: [ABSENT | DIVERGENT | UNVERIFIED]
  WHAT'S MISSING: [the specific code to add, correct, or remove, anchored to a file:line or module; for UNVERIFIED, the exact evidence needed]
  SOURCE: [where in the change spec this expectation came from]
```

If the status is IMPLEMENTED, write: "No gaps — every proposed change is present in the code."

**Step 6: Verdict.**
Write exactly:

```
IMPLEMENTATION STATUS: [NONE | PARTIAL | IMPLEMENTED]
CONFIDENCE: [high | medium | low]
COMPLETION: [n of m expectations present]
SUMMARY: [one sentence explaining the status]
NEXT STEPS:
- [per gap: the code change or evidence that closes it; or, if IMPLEMENTED, the lifecycle move]
```

- **IMPLEMENTED** → the lifecycle move: the `Status` can move to `Implemented`; then run R1 and the merge procedure in [change-specs.md](../../spec-creator/references/change-specs.md).
- **PARTIAL or NONE** → close the gaps; the change spec stays at `Accepted`.

## Design-change evidence

When an expectation concerns rendered appearance or interaction, resolve its token, style, and component sources and collect current render or interaction evidence. A new guidelines page proves that policy was documented, not that the interface changed; when a change mixes the two, apply [R2's guidelines rules](r2-canonical-vs-code.md#guidelines-and-visual-claims).

If the required evidence is unavailable, classify the expectation UNVERIFIED and state that missing evidence does not prove missing code. Do not merge on an unverified visual claim.

## Worked Example

**Input:** The change spec `.specs/changes/2026-05-21-add_tagging_to_entries.md`. Its `Type changes` fragment adds a `Tag` entity (`id`, `name`, `createdAt`) and adds `tagIds` to `Entry`. Its `Implementation notes` read: (1) add the `tags` store in `src/db/schema.ts` (bump version, `onupgradeneeded`); (2) add the `Tag` type + parser in `src/domain/tag.ts`; (3) wire the tag picker into the editor toolbar at `src/ui/Toolbar.svelte:40`. The code has `src/domain/tag.ts` (Tag type with all three fields) and a `tags` store in `src/db/schema.ts` (version bumped), but `Entry` has no `tagIds` field and `Toolbar.svelte` has no tag picker.

**Correct output:**

```
P1: The change spec proposes a Tag entity (id, name, createdAt), a tagIds field on Entry, a tags object store, and a tag picker in the editor toolbar.
P2: The implementing code lives in src/domain/ (tag.ts, entry.ts), src/db/schema.ts, and src/ui/Toolbar.svelte.
P3: The question under test: is each proposed change present in the current branch?

EXPECTATION EXTRACTION:
EXPECTATION 1: a Tag type with fields id, name, createdAt.
  SOURCE: Type changes $def Tag; Implementation notes step 2.
EXPECTATION 2: Entry carries a tagIds field.
  SOURCE: Type changes (modified Entry); Proposed changes → 01-domain-model.md → Entities.
EXPECTATION 3: a tags object store in the IndexedDB schema, with a version bump.
  SOURCE: Implementation notes step 1; Proposed changes → 04-persistence-and-export.md.
EXPECTATION 4: a tag picker wired into the editor toolbar.
  SOURCE: Implementation notes step 3.

IMPLEMENTATION RESOLUTION:
EXPECTATION 1: Tag type.
  1. Symbol Tag in src/domain/tag.ts? YES — fields id, name, createdAt. Shape matches.
  → FOUND at src/domain/tag.ts:6: PRESENT.
EXPECTATION 2: Entry.tagIds.
  1. Field tagIds on Entry in src/domain/entry.ts? NO.
  2. Defined elsewhere? NO. 3. From a dependency? NO.
  → ABSENT.
EXPECTATION 3: tags store + version bump.
  1. tags store in src/db/schema.ts with bumped version? YES.
  → FOUND at src/db/schema.ts:22: PRESENT.
EXPECTATION 4: tag picker in toolbar.
  1. Tag picker component or call in src/ui/Toolbar.svelte? NO.
  2. Elsewhere in src/ui/? NO. 3. From a dependency? NO.
  → ABSENT.

STATUS DETERMINATION:
PRESENT: 2 · DIVERGENT: 0 · ABSENT: 2  (of 4 expectations)
→ PARTIAL.

GAP LIST:
GAP: Entry.tagIds
  STATUS: ABSENT
  WHAT'S MISSING: add a tagIds field to the Entry type in src/domain/entry.ts and to its parser.
  SOURCE: Type changes (modified Entry); Proposed changes → 01-domain-model.md → Entities.
GAP: tag picker in toolbar
  STATUS: ABSENT
  WHAT'S MISSING: wire a tag picker into src/ui/Toolbar.svelte around line 40, per Implementation notes step 3.
  SOURCE: Implementation notes step 3.

IMPLEMENTATION STATUS: PARTIAL
CONFIDENCE: high
COMPLETION: 2 of 4 expectations present
SUMMARY: The Tag type and tags store have shipped, but Entry.tagIds and the toolbar tag picker are not yet in the code.
NEXT STEPS:
- Add tagIds to the Entry type and parser in src/domain/entry.ts.
- Wire the tag picker into src/ui/Toolbar.svelte:40.
- Re-run R3 once both land; on IMPLEMENTED, flip the change spec to Implemented and proceed to merge (R1 + merge procedure).
```
