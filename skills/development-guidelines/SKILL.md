---
name: development-guidelines
description: Write or update the coding rules page in a repo's specs, .specs/development-guidelines.md, or a package's additions to it. Covers toolchain, code style, error handling, limits, version control, testing, rules for AI agents and definition of done. Use to add, generate or change development guidelines, coding guidelines or coding standards. Not for visual design rules (use design-guidelines), checking code against the rules (use spec-reviewer), or editing AGENTS.md or linter config.
---

# Development Guidelines

Writes one page of a canonical spec set: the rules for everyone, human or agent, who writes code in the repo. The global page is `.specs/development-guidelines.md`; a package may add a thin delta page.

First read spec-creator's [conventions](../spec-creator/references/conventions.md) for the header, layering and closing block, and its [voice rules](../spec-creator/references/voice-and-decisions.md). They are not repeated here.

## When to use

- A spec set needs its development-guidelines page, or that page needs updating.
- spec-creator reaches this page in its Phase 3 (see [When invoked by spec-creator](#when-invoked-by-spec-creator)).
- A package needs a delta on top of the global page.

Use a sibling instead for any other spec page (spec-creator), visual or interaction rules (design-guidelines), or reviewing a spec (spec-reviewer). This skill does not install or configure the tools it describes.

## Rules versus mechanisms

This is how the conventions' split between policy, implementation and enforcement applies here:

| Statement | Goes in the body when | Otherwise |
|---|---|---|
| Rule: "no `any`", "two assertions per function" | The repo adopts it. It is canonical once written, even if older code breaks it | Open questions if undecided, else leave it out |
| Tool: a `Toolchain` row | The tool is set up in the repo | Open questions |
| Gate: "a pre-push hook runs lint" | The hook or CI job exists | Open questions |

The templates name tools and gates as if they exist. Check each one against the repo before keeping it, and tell the user about every gap you find. In a repo with no code yet, `## Toolchain` says that no tools are set up, and the chosen tools go in Open questions.

## Parameters

Resolve all three before writing. Detect first, then confirm them with the user in one round. Don't ask again about anything the user, the session or an existing guidelines page has already settled. A package page inherits the global page's style and version control.

### Languages

The page has one conventions section per language, primary language first.

| Signal | Language |
|---|---|
| `.ts`/`.tsx` files, `<script lang="ts">` in components, or `tsconfig.json` | TypeScript |
| `package.json` without those signals, or a `tsconfig.json` that only checks `.js` files (`checkJs`) | JavaScript |
| `Cargo.toml`, `rust-toolchain.toml`, `.rs` files | Rust |
| `pyproject.toml`, `requirements.txt`, `.python-version`, `.py` files | Python |

Propose the detected set and let the user add, drop or reorder. If nothing is detectable, ask, offering these four. For a language with no template, write its section from the style core and `common.md`, and note in Open questions that it had no template.

### Coding style

| Style | Priority | Correctness net | Errors | Structure |
|---|---|---|---|---|
| **Tiger Style** | Safety, then performance, then developer experience | Assertions | Data with typed reasons | Explicit linear flow, limits on everything |
| **Clean Code** | Maintainability | Tests | Exceptions | Small functions behind abstractions |

The two conflict, so a repo adopts one; never blend them. If the user or repo already declares a style, use it. Otherwise ask, stating the differences above. If the user has no preference, use Tiger Style.

### Version control

- `.jj` at the repo root: jujutsu, even when `.git` is also there. jj on a Git backend has both.
- Only `.git`: git.
- Neither: ask, or leave the section out and note that in Open questions.

In a jj repo, offer to document git as well, for contributors who use the Git backend directly or a planned migration. Include it only if the user says yes.

## Workflow

### 1. Choose the placement

- **Global (default):** `.specs/development-guidelines.md`, scope `Repo-wide`. Create `.specs/` if it is missing.
- **Per-package:** `.specs/<package>/specs/NN-development.md`, or beside the package's specs if they live elsewhere. Use the next free reading-order number. Write one only when the package differs from the global rules (another test runner, an extra language, a stricter limit). It opens with a **Read first** link to the global page and holds only the differences, under the same headings as the global page; omit every section with no difference. If a per-package spec set already exists, confirm the placement with the user.

If the page already exists, update it: keep its settled decisions and change only what the request needs.

### 2. Resolve the parameters

Settle the languages, style and version control, and tell the user which you are using. Get the spec owner and today's date for the header.

### 3. Assemble the page

Read these files, and no others from `references/`:

1. [`common.md`](references/common.md): sections and bullets that every page shares.
2. The style core: [`tiger-style.md`](references/tiger-style.md) or [`clean-code.md`](references/clean-code.md).
3. For each language, its base file and the overlay for the chosen style:

| Language | Base | Tiger Style overlay | Clean Code overlay |
|---|---|---|---|
| TypeScript | [`typescript.md`](references/typescript.md) | [`typescript-tiger.md`](references/typescript-tiger.md) | [`typescript-clean.md`](references/typescript-clean.md) |
| JavaScript | [`javascript.md`](references/javascript.md) | [`javascript-tiger.md`](references/javascript-tiger.md) | [`javascript-clean.md`](references/javascript-clean.md) |
| Rust | [`rust.md`](references/rust.md) | [`rust-tiger.md`](references/rust-tiger.md) | [`rust-clean.md`](references/rust-clean.md) |
| Python | [`python.md`](references/python.md) | [`python-tiger.md`](references/python-tiger.md) | [`python-clean.md`](references/python-clean.md) |

In every reference file, headings are page headings and bullets are page text. Blockquotes are instructions to you; don't copy them.

Page order, with the source of each section:

```
# Development Guidelines
(header, then one opening paragraph: who the page is for, the style, the languages)

## Toolchain                              common + each base
## <Style> — the pervasive style          style core
## Defensive coding and assertions        style core (Tiger Style)
   ### Where to validate
   ### Assertions in <Language>           overlay, one per language
   ### Errors are data
   ### Make invalid states unrepresentable
## Error handling and boundaries          style core (Clean Code, replaces the section above)
   ### Where validation lives
   ### Error handling in <Language>       overlay, one per language
   ### Use exceptions, not return codes
   ### Make intent explicit
## Limits and bounds                      style core
## Version control                        common
## <Language> conventions                 one per language
   ### Formatting and linting             common + base
   ### Code style                         base + overlay
   ### Naming                             common + base + overlay
   ### Testing                            common + base
   ### Documentation                      common + base
## Repository hygiene                     common
## Guidelines for AI agents               style core + common
## Definition of done                     style core + common + each base
## Assumptions and open questions
```

The templates are starting points, so adapt them to the repo:

- Use the repo's real tools, commands, paths and versions, and drop what it does not use.
- Where the repo already has its own convention or size limit, use that.
- Under `## Limits and bounds`, name the repo's limit constants where they exist, but keep their values off the global page. A single-project repo has no per-package specs, so name the spec page that holds the values instead.
- State each rule once. If two source files give the same rule, keep the more specific wording.

### 4. Write the closing block

- **Decisions:** the choices that shape the page and why, such as the style, test runner, limits, and pre-push versus pre-commit checks.
- **Open questions:** every tool or gate that is named but not set up, and every undecided rule.

### 5. Cross-link and check

1. Add the page to `.specs/README.md`, creating the index if needed. For a package page, index the package's spec set there.
2. For a package page, make sure the README of the package's spec set points at the global specs and then lists the package set, and that the **Read first** link resolves.
3. Check that links to this page from `architecture-principles.md` and any `00-overview.md` resolve. Add a link to the overview's detail-pages table if it has none.
4. Run spec-creator's [`checklist.md`](../spec-creator/references/checklist.md).

## When invoked by spec-creator

spec-creator has already set the placement, owner and date, so skip step 1. Do steps 2 to 4, then hand back: spec-creator does step 5 in its Phase 4.
