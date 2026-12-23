# Pre-handoff checklist

Run this before declaring a spec done. The rules behind it are in [conventions.md](conventions.md). It does not apply to records in `.specs/reviews/`. For a **change spec**, use [§Change specs](#change-specs) in place of the Branch reality, File structure, Headers, Layered structure, and Schema sidecar sections; the others still apply. For a spec with **no code yet**, read "exists" and "has" as "is intended", and check that the overview says no code exists.

## Branch reality

- [ ] Every body section describes code, configuration, or contracts that exist in the current branch. Adopted guidelines are current policy.
- [ ] No body section uses "MVP", "at MVP", "deferred", "for now", "for the moment", or "in the next iteration". Aspirational content is only in the closing block.
- [ ] Anything the spec describes that the code lacks is captured as an Open question and flagged to the user.

## Guidelines pages

The skill that writes a guidelines page checks its content. Here, check only that it fits the set.

- [ ] Visual surfaces have a design guidelines page, and web surfaces used on phones or tablets have a mobile design guidelines page. A desktop-only or native skip is recorded as a Decision; backend-only scope needs neither page nor reason.
- [ ] The mobile page opens with a Read first link to the design page, when there is one, and does not restate or override it.
- [ ] Policy, implementation, and enforcement are kept [distinct](conventions.md#policy-implementation-and-enforcement), and known gaps are in Open questions.
- [ ] No result is reported as passing without evidence.

## File structure

- [ ] Pages in a per-package set, or in a single-project repo's own set, are named `NN-name.md` (two-digit prefix, kebab-case). Other global specs in `.specs/` are not numbered.
- [ ] Every numbered set has a `00-overview.md`.
- [ ] A `canonical-types.schema.json` exists if the spec describes typed entities.

## Headers

- [ ] Every page opens with `**Status:** … · **Date:** YYYY-MM-DD · **Owner:** …`.
- [ ] Status is `Draft`, `Implemented`, or `Deprecated`.
- [ ] Date is the last meaningful revision: today for new or changed pages.
- [ ] Global specs, and per-package pages that shadow one, add `· **Scope:** …`.

## Closing block

- [ ] Every page ends with `## Assumptions and open questions`, holding `**Assumptions**`, `**Decisions**`, and `**Open questions**`. An empty one says `(None at this stage.)`.
- [ ] Every non-obvious choice on the page has a Decision, in the form `*<label>.* **<choice>.** <rationale>`.
- [ ] No Decision offers a superlative ("best", "easiest", "most powerful") as its rationale.

## Layered structure

- [ ] A per-package page on a topic that a global page covers opens with a **Read first** link and states only the deltas. No global rule is restated.
- [ ] No global spec references a per-package file (`README.md` indexes are exempt).
- [ ] App-specific limit values are in per-package specs; the rule for declaring limits is in the global development guidelines.

## Schema sidecar

- [ ] `$schema` is `https://json-schema.org/draft/2020-12/schema`.
- [ ] Per-package schemas `$ref` the global schema for shared types instead of redefining them.
- [ ] Every entity in the prose is in the schema, and every entity in the schema is described in the prose.
- [ ] Schema fields match what the code persists or sends, with no "reserved" fields.

## Cross-links

- [ ] Every internal link resolves from the file that contains it. From `.specs/<package>/specs/`, a global page is `../../<name>.md`; from a co-located `apps/<package>/.specs/`, it is `../../../.specs/<name>.md`.
- [ ] **`.specs/README.md` lists every spec file you wrote or moved.** Go through the diff path by path; this is the most common miss.
- [ ] A per-package set has a `README.md` that opens with a pointer to the global specs and lists the set.
- [ ] Content promoted to a new global spec is gone from the per-package page, whose Read first link points to the new spec.

## Voice

- [ ] No emoji, no exclamation points, and none of the words under [Cuts](voice-and-decisions.md#cuts).
- [ ] The body is in present tense (change specs follow their [own voice rule](change-specs.md#how-a-change-spec-differs-from-a-canonical-spec)); Decisions and Open questions follow the [tense table](voice-and-decisions.md#tense).

## Length and rhythm

- [ ] Each page is roughly 100–300 lines; architecture and guidelines pages may be longer.
- [ ] No paragraph is longer than about four sentences.
- [ ] Lists with parallel structure are tables, and shapes are ASCII diagrams.

## Change specs

See [`change-specs.md`](change-specs.md).

- [ ] The file is one markdown document at `.specs/changes/YYYY-MM-DD-short_snake_case_title.md`.
- [ ] The header is `**Status:** … · **Date:** … · **Owner:** … · **Target:** …`, with Status `Proposed`, `Accepted`, `Implemented`, or `Merged`.
- [ ] `Affected spec pages` lists every canonical page the change touches, with links that resolve from `.specs/changes/`.
- [ ] Each `Proposed changes` block names the exact canonical section, is marked Add, Modify, or Remove, and is written in canonical voice. Modify and Remove blocks quote the current text. Every affected markdown page has a block, and every block's page is listed.
- [ ] New and changed entities are in an inline `$defs` fragment under `Type changes`, using Draft 2020-12 and `$ref`s to the global shared types.
- [ ] A `Merge plan` spells out the steps to fold the change in.
- [ ] Undecided design is in Open questions, not hedged in the body.
- [ ] `.specs/README.md` lists the file under Change specs.
- [ ] **After a merge**: every block is on its canonical page, the schema fragment is folded in, the file is in `.specs/changes/merged/` with working links, `Status: Merged` and a `**Merged:**` date, and `.specs/README.md` no longer lists it as pending.

## When a check fails

- **A missing piece** (typo, link, closing block, schema entity): fix it in place.
- **A branch-reality violation**: tell the user, and either move the claim to Open questions or offer a change spec for the missing code.
- **Voice problems in many places**: rewrite the page in one pass instead of patching.

Run the checklist again after fixing.
