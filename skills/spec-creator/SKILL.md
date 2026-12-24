---
name: spec-creator
description: Write or change the formal software specs in a repo's .specs/ directory, which describe what an app, package or codebase contains and how it behaves. Use to spec out an app, built or not, create, extend, revise or fix a spec, write software design or architecture docs, draft a change spec or RFC, merge a shipped change spec, bring a spec back in line with the code, or promote package content to a repo-wide spec. Not for reviewing a spec (use spec-reviewer), a coding or visual design guidelines page on its own (use that guidelines skill), or READMEs, tutorials, runbooks and API references.
---

# Spec Creator

Writes canonical design specifications: numbered, layered, cross-linked markdown that defines what exists in the current branch or, for something new, what will be built. Also writes change specs, which propose a delta to a spec that is already built or locked, and merges them once they ship.

## Choose the path

| Request | Path |
|---|---|
| Spec an app, package, or codebase, or add one to an existing spec set | [§Workflow](#workflow), all four phases |
| Bring canonical pages up to date with code that has already shipped | [§Workflow](#workflow), touching only the affected pages; update each page's date |
| Promote per-package content to a global spec, layer a per-package spec on a global one, or model a spec on another one ("use ../foo/specs as a template") | [§Workflow](#workflow), with [`references/examples.md`](references/examples.md) as a walkthrough |
| Change, extend, or settle a question in a spec whose pages are still an unbuilt `Draft` | [§Iterating on an unbuilt spec](#iterating-on-an-unbuilt-spec): edit the pages directly. Never a change spec |
| Lock an agreed spec before it is built | [§Iterating on an unbuilt spec](#iterating-on-an-unbuilt-spec) |
| Propose a change that is not built yet to pages that are built or `Locked` | [§Change specs](#change-specs) |
| Merge a shipped change spec | [§Change specs](#change-specs) |
| Only a development, design, or mobile design guidelines page | The matching [companion skill](#companion-skills) |
| Review a spec, or check whether code matches one | `spec-reviewer` |

Do not use this skill for a `README`, runbook, tutorial, API reference, or other prose-first doc. Specs define structure — entities, lifecycles, contracts, conventions — and contain no walkthroughs.

## Core principle

**A spec is the canonical definition of what exists in the current branch.** Not a plan, a wishlist, or an MVP cut. A `Routes` section lists routes that exist; a schema holds only fields the code has. Aspirational content — "to be tuned later", "deferred", "next iteration" — lives **only** in the page's closing block.

If the spec describes something the code does not have, that is a **divergence**. Flag it to the user and record it as an Open question; do not paper over it with "deferred at MVP". Closing the gap is separate work: a code change, or a change spec.

Two cases qualify this rule:

- **Adopted policy.** A rule on a guidelines page is a current contract even before all code conforms. See [Policy, implementation, and enforcement](references/conventions.md#policy-implementation-and-enforcement).
- **No code yet.** When the user wants a spec for something that has not been built, write the intended design in the same present-tense voice, state in the overview that no code exists and the spec is the target, and put anything undecided in Open questions. Do not invent tooling, enforcement, or file locations as if they existed. Then [iterate on it](#iterating-on-an-unbuilt-spec) until the user locks it or builds it.

## Companion skills

| Skill | Owns | Invoke |
|---|---|---|
| [`development-guidelines`](../development-guidelines/SKILL.md) | The development guidelines page | Phase 3 |
| [`design-guidelines`](../design-guidelines/SKILL.md) | The design guidelines page | Phase 3 |
| [`mobile-design-guidelines`](../mobile-design-guidelines/SKILL.md) | The mobile design guidelines page | Phase 3, after `design-guidelines`, which governs where the two overlap |
| [`spec-reviewer`](../spec-reviewer/SKILL.md) | Reviews of canonical and change specs | Phase 1 on suspected drift between code and an existing spec; after drafting a change spec; before merging one |

Invoke a companion through the host's skill mechanism, or read and follow its `SKILL.md` if there is none. If it is not installed, tell the user and carry on without that page or review.

Do not write a guidelines page by hand. Pass the companion the scope, owner, date, and any answers already given. It asks only about what is unresolved, writes its page, and returns the path, decisions, and open questions. You then run Phase 4 once for the whole set.

## Workflow

### Phase 1 — Investigate

Do this before writing anything. Read [`references/conventions.md`](references/conventions.md) first: it holds the layout, naming, header, and closing-block rules.

1. **Read any template the user pointed at**, every file in it. Capture its file naming, header format, section conventions, and sidecar files. Follow its shape, but keep this skill's core principle, header fields, and closing block.
2. **Read existing specs and notes**: `.specs/`, `.specs/<package>/`, any co-located `<package-location>/.specs/`, `README.md` files, `CHANGELOG.md`. Match the shape and cross-link style already in use, and extend what is documented rather than reinventing it.
3. **Read the actual code** the spec covers: entry points, key modules, route handlers, stores and state, configuration. Note what exists, what doesn't, and what is load-bearing.
4. **Decide the layering** — which content is global and which is per-package. See [Layered structure](references/conventions.md#layered-structure).

If the code contradicts an existing doc, or two packages disagree on one convention, stop here: show the user both versions, ask which is right, and write nothing until they answer. Skip the question only if the user has already settled it or told you not to ask. See [When the spec contradicts the code](references/voice-and-decisions.md#when-the-spec-contradicts-the-code).

### Phase 2 — Plan the structure

Choose the file set, and tell the user what it is before writing, including any guidelines pages it adds. Numbers are a reading order, not a schema; pick pages that match the project's surface area.

Per-package set, for a small app:

```
00-overview.md
01-domain-model.md
02-app-shell.md
03-runtime.md            (e.g. editor runtime, query engine)
04-persistence-and-export.md
05-design.md             (Read first: global page; package deltas only)
06-architecture.md       (Read first: global page; package deltas only)
07-development.md        (Read first: global page; package deltas only)
canonical-types.schema.json
```

A larger app splits further, for example `02-routes.md`, `03-api-contract.md`, `04-storage.md`, `05-jobs.md`, `06-auth.md`.

| Page | Include |
|---|---|
| Overview (`00-overview.md`) | Always |
| Domain model | When the spec describes more than one entity |
| `canonical-types.schema.json` | When the spec has typed entities, even a few |
| Architecture / package layout | When applicable |
| Development guidelines | When applicable |
| Design guidelines | For human-facing visual surfaces; not for backend-only scope |
| Mobile design guidelines | For web surfaces used on phones or tablets; not for backend-only scope, surfaces confirmed as desktop-only, or native apps, whose mobile concerns belong in design guidelines |

- When a global guidelines page already exists, reuse it. Add a per-package development, design, or mobile page only for genuine deltas; otherwise link the global page from the overview.
- Record a desktop-only or native skip of the mobile page as a Decision in design guidelines, or in the package overview when only one package is affected or there is no design page.

Typical global set: `architecture-principles.md`, `development-guidelines.md`, `design-guidelines.md`, `mobile-design-guidelines.md` (the last two under the conditions above), and `canonical-types.schema.json` for shared types only.

### Phase 3 — Write

Write one file at a time, cross-linking as you go. Before the first page, read [`references/voice-and-decisions.md`](references/voice-and-decisions.md). Before an overview, domain model, component page, architecture page, or schema, read its skeleton in [`references/section-templates.md`](references/section-templates.md) and adapt it to the code. Invoke the [companion skill](#companion-skills) for each guidelines page. Keep a running list of the non-obvious choices each page makes; every one becomes a Decision in its closing block.

### Phase 4 — Cross-link

The spec is not done until all four steps are.

1. **Update `.specs/README.md`**, creating it if absent, even for a one-page spec, so that it indexes every spec file and directory you created or moved: global specs in the global list, per-package sets in the per-package section, change specs in the Change specs section.
2. **For a per-package set, update its `README.md`** ([rule 7](references/conventions.md#layered-structure)).
3. **Run [`references/checklist.md`](references/checklist.md)** and fix what it finds.
4. **Deal with what is still open.** For an unbuilt `Draft`, list the Open questions and ask the user to settle them; the answers go into the pages, so do not mention change specs. For built or `Locked` pages, collect the Open questions and any Decision that names a planned-but-absent change. If there are any, ask the user whether to draft change specs for them, one per coherent change. If yes, follow [§Change specs](#change-specs); if no, leave them where they are. Never create one without asking.

## Iterating on an unbuilt spec

A new project's spec normally goes through several rounds before anyone builds it. Until its pages are built or `Locked`, they are a working draft with nothing to protect, so the draft itself is what changes. This holds however the request is worded: "propose", "change", and "add" all mean edit the draft.

Check the status and the code of the pages the change touches:

| Pages the change touches | Do this |
|---|---|
| All are `Draft` and describe something with no code | Edit them in place |
| Any is `Locked` or `Implemented`, or is a `Draft` describing code that exists | Write a [change spec](#change-specs) for the whole change |

To edit in place:

1. **Change every page the new design affects**, plus the schema, so that the set describes only the new design. Leave no trace of the old one: no "previously", no changelog.
2. **Update the closing blocks.** Replace a Decision that the change reverses, and turn an answered Open question into a Decision.
3. **Set each edited page's date to today** and keep its status `Draft`.
4. **Run [Phase 4](#phase-4--cross-link).**

If the user asks outright for a change spec here, write nothing yet: say that the spec is an unbuilt draft, so there is no agreed version to propose a change to, and ask whether to put the change straight into the pages or lock the spec first. If a change spec already targets an unbuilt `Draft`, tell the user and offer to fold it in: apply its blocks to the pages, delete it, and remove it from `.specs/README.md`.

**Locking.** When the user says the spec is agreed, signed off, or frozen, set the status of its pages to `Locked` and change nothing else. Do not lock a spec on your own initiative. If the user reopens it, set the pages back to `Draft`.

**Once it is built**, bring the pages up to date with the code, remove the statement that no code exists, and set them to `Implemented` when the owner confirms them.

## Change specs

A **canonical spec** describes what exists. A **change spec** is a single document at `.specs/changes/YYYY-MM-DD-short_snake_case_title.md` that proposes a delta to it, complete enough for an agent to implement from the document and its references. Until the change ships, the canonical pages stay as they are. Write one only against pages that are built or `Locked`; an unbuilt `Draft` is [edited directly](#iterating-on-an-unbuilt-spec).

Status runs `Proposed` → `Accepted` → `Implemented` → `Merged`. Merging applies the change to the canonical pages and moves the document to `.specs/changes/merged/`.

Read [`references/change-specs.md`](references/change-specs.md) before writing or merging one.
