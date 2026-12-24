# Review Template R2: Canonical Spec vs Implemented Code

Use to check a canonical spec page against the code it describes, in both directions: every body claim maps to code that exists, and every significant code feature is in the spec.

Do every step in order. Write out each step's result before starting the next; do not summarize or skip. If the page is a guidelines page, or a claim is about rendered appearance or interaction, read [Guidelines and visual claims](#guidelines-and-visual-claims) before Step 1.

**Unbuilt specs.** A spec set for something new may say in its overview that no code exists yet. If you find no code either, there is nothing to compare: report "not built yet", give no verdict, and stop. If some code exists, run the procedure, and treat each MISSING claim as work still to do instead of drift; its remedy is to build it and to update the overview, not to draft a change spec.

## Procedure

**Step 1: State premises.**
Write exactly three lines:

```
P1: The spec page [path] claims [list the concrete, checkable claims — entities, fields, routes, contracts, lifecycles, limits].
P2: The implementing code lives in [paths / modules in scope].
P3: The spec rule under test: the body describes only what exists in the current branch (missing code = divergence, not "deferred").
```

**Step 2: Claim resolution (forward pass).**
For EACH concrete claim in the spec body, and in the `canonical-types.schema.json` `$defs` for its entities, locate the code counterpart using this exact sequence. Write out each sub-step. STOP ends the sequence for that claim, not the review:

1. Is there a symbol (type, function, route, field, constant) with this name/shape in the module the page names? If yes → compare shape, then STOP.
2. Is it defined elsewhere in the package? Search. If yes → compare shape, then STOP.
3. Is it provided by a dependency or framework (e.g. a route registered via config, a field from an ORM base)? If yes → resolve there, then STOP.
4. None of the above → MISSING.

A matching name proves nothing: compare the shape (fields, including inherited ones; return type; route path; limit value).

Classify each claim:

```
CLAIM [n]: [spec text — the claim being checked]
  → FOUND at [file:line], shape matches the spec: CONFORMS
  → FOUND at [file:line], but [field / return type / route path / limit value differs]: MISMATCH — [detail]
  → no counterpart in code: MISSING
  → adopted policy, confirmed at its source: POLICY CONFIRMED (guidelines pages only)
  → required rendered or interaction evidence unavailable: UNVERIFIED — [evidence needed]
```

**Step 3: Coverage resolution (reverse pass).**
For each significant exported or public code symbol in scope (entity, route, public API, persisted field, named limit), check whether the body of any canonical page describes it. Write:

```
SYMBOL [file:line]: [name]
  → described at [spec page → heading]: SPEC'D
  → not described anywhere in the spec body: UNSPEC'D — [what the spec omits]
```

Skip private helpers and incidental internals; the reverse pass is for the surface the spec is meant to define. If you did not trace every public symbol in scope, say so and lower CONFIDENCE.

**Step 4: Divergence classification.**
First read the pending change specs in `.specs/changes/`. If one already covers a divergence, name it and make the remedy "merge that change spec" (after R3 and R1) instead of a separate edit.

For each MISSING, MISMATCH, or UNSPEC'D result, classify it and assign the spec-creator remedy. Write:

```
DIVERGENCE: [the claim or symbol]
  TYPE: [MISSING impl (from MISSING) | INCORRECT impl (from MISMATCH) | UNSPEC'D feature]
  SOURCE OF TRUTH: [does the code or the spec hold the intended reality? state which and why]
  SUFFICIENCY TEST: if this were the only change made, would the spec and code agree? [yes/no — if no, what else diverges]
  REMEDY:
    - code is right, spec is stale or silent → update the body, or add a section, to match the code
    - spec is right, code is wrong → flag to the user; the fix is a code change, not a spec edit
    - spec is right, code is absent → flag to the user; offer to move the claim to an Open question or draft a change spec
    - adopted policy, UI or code does not comply → keep the rule; report the conformance gap
    - genuinely undecided → ask the user, or record an Open question
```

A body claim with no code is always a divergence. "It's basically there" and "deferred" do not resolve it, whether the page or the user says so. A deferral excuses the missing code, not the body claim: list it under DIVERGENCES with the edit that takes the claim out of the body.

**Step 5: Edge cases.**
List every claim you could only partially verify — dynamic registration, generated code, behavior behind a feature flag, anything the provided context did not let you trace fully. If none, write: "All claims verifiable from the provided context."

**Step 6: Verdict.**
Use the first line that applies:

- DIVERGES: Step 2 found any MISSING or MISMATCH.
- CONCERNS: Step 2 found an UNVERIFIED claim or an unresolved policy conflict, OR Step 3 found an UNSPEC'D feature, OR Step 5 lists a claim you could only partially verify.
- LIKELY_CONFORMS: every checked claim conforms, but you could not see all the code in scope. Missing rendered or interaction evidence is CONCERNS, not this.
- CONFORMS: every body claim maps to code and no significant symbol is unspec'd.

Write exactly:

```
VERDICT: [CONFORMS | LIKELY_CONFORMS | CONCERNS | DIVERGES]
CONFIDENCE: [high | medium | low]
SUMMARY: [one sentence explaining the verdict]
DIVERGENCES:
- [TYPE]: [claim or symbol, with its path, heading, file:line, or field] → [the edit or change that resolves it]
```

## Guidelines and visual claims

On development, design, and mobile design guidelines pages, classify each claim before Step 2:

- **Adopted policy:** resolve it to the authoritative guideline and its scope or decision, not to a same-named code symbol. Record `POLICY CONFIRMED`; this is not evidence that the implementation complies. Conflicting or unconfirmed policy is a policy conflict in Step 6.
- **Implementation:** resolve it to source as usual, extended to token/theme files, styles, component variants, assets, rendered states, and interaction evidence as needed.
- **Enforcement:** inspect the named test, command, or CI configuration. A requirement alone does not prove that a check exists or passed.

To assess conformance to adopted rules, derive a separate compliance claim for each applicable rule and implemented surface in scope, and verify it as an implementation claim. Confirming policy never gives the UI a pass. If no UI exists yet (greenfield), compliance is not applicable; say so in SUMMARY. If UI is expected but absent, that is a divergence.

Visual hierarchy, reflow, focus behavior, and motion may need rendered or interaction evidence as well as source:

- Step 2: when required evidence is unavailable, use `UNVERIFIED`, not MISSING or CONFORMS. Name the target, state, theme, and evidence you inspected.
- Step 3: include significant UI patterns, not only exported symbols.
- Step 4: report known implementation gaps even when the guidelines already disclose them.
- Step 6: also list each UNVERIFIED claim and policy conflict under DIVERGENCES, with the evidence or decision needed.

One test or screenshot is not evidence for all states or for accessibility compliance.

## Worked Example

**Input:** `.specs/editor/specs/01-domain-model.md` claims three entities: `Entry` (with fields `id`, `body`, `createdAt`, `updatedAt`), `Workspace`, and `Tag`. The code in `src/domain/` defines `entry.ts` (fields `id`, `body`, `createdAt` — no `updatedAt`) and `workspace.ts`. There is no `tag.ts`. The code also defines `src/domain/draft.ts` (a `Draft` entity) that the spec does not mention.

**Correct output:**

```
P1: The spec page .specs/editor/specs/01-domain-model.md claims entities Entry (id, body, createdAt, updatedAt), Workspace, and Tag.
P2: The implementing code lives in src/domain/ (entry.ts, workspace.ts, draft.ts).
P3: The spec rule under test: the body describes only what exists in the current branch.

CLAIM RESOLUTION (forward pass):
CLAIM 1: Entry entity with fields id, body, createdAt, updatedAt.
  1. Symbol Entry in src/domain/entry.ts? YES — fields id, body, createdAt. No updatedAt.
  → FOUND at src/domain/entry.ts:8, but updatedAt is absent: MISMATCH — spec claims a field the type lacks.
CLAIM 2: Workspace entity.
  1. Symbol Workspace in src/domain/workspace.ts? YES — shape matches.
  → FOUND at src/domain/workspace.ts:5: CONFORMS.
CLAIM 3: Tag entity.
  1. Symbol Tag in the named module? NO.
  2. Defined elsewhere in src/domain/? NO. 3. From a dependency? NO.
  → MISSING.

COVERAGE RESOLUTION (reverse pass):
SYMBOL src/domain/entry.ts:8: Entry → described at 01-domain-model.md → Entities: SPEC'D.
SYMBOL src/domain/workspace.ts:5: Workspace → described: SPEC'D.
SYMBOL src/domain/draft.ts:6: Draft → not described anywhere: UNSPEC'D — the spec omits the Draft entity entirely.

DIVERGENCE CLASSIFICATION:
DIVERGENCE: Entry.updatedAt
  TYPE: INCORRECT impl (spec over-claims a field).
  SOURCE OF TRUTH: unclear — either the field was dropped from code or never added. Ask the user.
  SUFFICIENCY TEST: fixing only this still leaves Tag missing and Draft unspec'd → no.
  REMEDY: if updatedAt was intentionally dropped, remove it from the body; if it should exist, this is a divergence to flag (code change, not a spec edit).
DIVERGENCE: Tag entity
  TYPE: MISSING impl.
  SOURCE OF TRUTH: the spec body describes Tag but no code backs it.
  SUFFICIENCY TEST: independent of the other two → no.
  REMEDY: DIVERGENCE per core principle — flag to user; move Tag to an Open question or draft a change spec for it; do NOT leave it asserted in the body.
DIVERGENCE: Draft entity
  TYPE: UNSPEC'D feature.
  SOURCE OF TRUTH: the code (Draft exists and ships).
  SUFFICIENCY TEST: independent → no.
  REMEDY: add a Draft entity block to the body (spec-creator authors it), with a Decision recording why it exists.

EDGE CASES:
- Entry.body type (string vs rich-text node) could not be fully verified without reading the serializer; flagged for confirmation.

VERDICT: DIVERGES
CONFIDENCE: high
SUMMARY: The page over-claims Entry.updatedAt, describes a Tag entity the code never shipped, and omits the Draft entity the code defines.
DIVERGENCES:
- INCORRECT impl: Entry.updatedAt → confirm intent, then remove from body or flag the code gap.
- MISSING impl: Tag → flag divergence; route to Open question or change spec.
- UNSPEC'D feature: Draft → add a body section for it.
```
