# Voice and decisions

## Voice

**Declarative present tense, short sentences, no marketing voice.**

Good:

> The editor app is client-only for the editing surface. The single server-side concession is `/api/opengraph` — a SvelteKit endpoint that fetches a URL server-side, parses the OpenGraph / Twitter / `<meta>` tags with `linkedom`, and returns structured metadata for the OpenGraph link card node.

It names the endpoint, the library, and what is parsed. It acknowledges a non-obvious choice ("server-side concession") and leaves the *why* to the Decisions block.

Bad:

> The editor app uses a powerful and easy-to-use server-side endpoint to seamlessly fetch beautiful OpenGraph data. This makes link previews work perfectly!

It praises instead of describing, and "makes link previews work" does not say what the endpoint does.

### Cuts

- "easily", "simply", "just", "powerful", "robust", "scalable", "seamlessly", and similar words that describe nothing measurable. If a seam is hidden, say where it is.
- "In order to" → "to".
- "It should be noted that", "It is important to" → delete.
- Exclamation points and emoji.

## Tense

| Where | Tense | Example |
|---|---|---|
| Body | Present | "The autosave loop debounces dirty events by 500 ms." |
| Decisions | Past for the act of choosing; present or a fragment for reasons that still hold | "*Autosave debounce.* **500 ms.** We chose this because…" |
| Open questions | Question | "*Migration strategy.* When `tags` joins `StoredDocument`, does `onupgradeneeded` rewrite in place, or create a v2 store and copy?" |

Watch for these in the body:

- **"will be"**, **"would"** — rewrite in the present if the thing exists ("The validator would reject…" → "The validator rejects…"); otherwise move it to Open questions.
- **"may"** — fine for user choice ("the user may collapse the sidebar"), vague for system behaviour ("the system may fail" — under what conditions?).

## The Decisions pattern

The three parts of the closing block:

| Label | What goes here | Example |
|---|---|---|
| **Assumptions** | Facts the spec depends on but does not control | "IndexedDB is available", "the user has a desktop browser" |
| **Decisions** | Choices made, with rationale. Every non-obvious choice on the page is here | "*Persistence.* **IndexedDB.** Local-first…" |
| **Open questions** | Choices not made yet, facts not known yet, and gaps between spec and code | "*Codegen tool.* Which tool generates Valibot from JSON Schema? Open until the second consumer arrives." |

"We assume IndexedDB is available" is an Assumption, even if it was written as a Decision. "*Quota exhaustion.* No defined behaviour" is not a question: ask one ("What happens when the quota is exhausted?"), or record the choice as a Decision.

### Format

```markdown
**Assumptions**

- <Fact.>

**Decisions**

- *<short label>.* **<the choice>.** <one or two sentences of why>

**Open questions**

- *<short label>.* <question, and what blocks its resolution>
```

### Good Decisions

```markdown
- *Persistence layer.* **IndexedDB via `idb`.** Simpler than raw IndexedDB; mature; small; well-typed. localStorage is a non-starter (size limit, sync API).
- *Bootstrap-token lifetime.* **300 seconds** (`BOOTSTRAP_TOKEN_TTL_SECONDS`). Balances slow-AMI boot against leak window.
- *Heavy lint/test gate.* **Pre-push, never pre-commit.** Pre-push keeps commits cheap, which suits iterative jj workflows.
```

### Bad Decisions

- `*Database.* **DynamoDB.** Team agreed.` — not a rationale.
- `*Caching.* **Yes.** We need caching.` — restates the choice.
- `*Authentication.* **OIDC.** It's the best.` — superlative without a comparison.
- `*Theme.* **Dark mode supported.** Modern apps need dark mode.` — appeal to fashion.

## When the spec contradicts the code

If the code does X but an existing doc says Y, ask the user which is canonical before writing the page. If they told you not to ask, describe X and record the conflict as an Open question. Do not invent a third version that matches neither.

- **X is right.** Describe X. Add a Decision recording why, or an Open question if the reason is unknown.
- **Y is right.** The code has to change. Keep Y out of the body as a claim about today's code: record the gap as an Open question, and offer a change spec.

## Length and rhythm

- Open every page with a short paragraph saying what it covers and pointing to related pages.
- Separate major sections with `---`.
- Use tables for lists with parallel structure: routes, tokens, fields, limits.
- Use ASCII diagrams for shapes and flows: system shape, state machines, dependency graphs.
- Keep each code block to one language and purpose: JSON for schemas, TypeScript for signatures, shell for commands.
- Split a paragraph longer than about four sentences, or make it a list.
