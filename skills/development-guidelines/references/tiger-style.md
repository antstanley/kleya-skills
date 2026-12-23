# Tiger Style core

## Tiger Style — the pervasive style

This project adopts **Tiger Style** as its pervasive coding style. It is the default, not a recommendation: a deviation needs a written reason in the change description.

The design priorities are **safety, performance, developer experience, in that order**. When they conflict, safety wins.

The short form: **be defensive and validate everything.** Assume any input you did not produce is wrong, and any invariant you did not assert can be violated. Make every limit explicit, every error handled, every assumption checked.

- **Zero technical debt.** Do it right the first time; the second time often does not arrive.
- **Simple, explicit control flow.** Linear flow, with no combinators or chains that hide branches. No recursion: iterate with an explicit bound. The rare unavoidable case asserts its bound at entry.
- **Limits on everything.** Every loop, queue, retry, cache and payload has a declared upper bound. A loop that is meant to run forever asserts an invariant in its body.
- **Hard size limits.** 70 lines per function, 100 columns per line. The formatter is set to that width; lint or review catches long lines it cannot wrap, and long functions.
- **Assertions are first-class code.** They detect programmer errors, and the only correct response to a violated assertion is to crash. Average at least two meaningful assertions per function: preconditions on entry, postconditions on exit, invariants in between. Asserting a constant truth does not count.
- **Names carry units, and related names align.** Units and qualifiers go last, in descending significance: `latency_ms_max`, not `max_latency_ms`. Related names have the same length where reasonable: `source` / `target`, not `src` / `dest`.
- **Always say *why*.** Comments and commit descriptions explain the rationale, not the action. A comment is a full sentence about a non-obvious constraint, workaround or invariant.

> Write the name examples in the case of the page's primary language.

## Defensive coding and assertions

### Where to validate

Validate at every boundary where data crosses from a place you do not control into one you do.

| Boundary | What to validate | How |
|---|---|---|
| External request → handler | Body shape, sizes, IDs, enums | Schema validation against `canonical-types.schema.json` (or its derived types) before the handler sees the data |
| Adapter → core | Domain invariants | Assert preconditions at the top of every core function |
| Core → adapter | Adapter contract | Assert the shape of what the adapter returns |
| Disk / blob read | Round-trip integrity | Re-validate on read, even data you wrote; pair the check with the write site |
| Wire decode | Frame discriminant + payload shape | Reject unknown frames; do not best-effort parse |
| Third-party API response | Status, content type, body shape | Treat third parties as adversarial; never deserialize and trust the result |

> The overlays' `### Assertions in <Language>` subsections go here.

### Errors are data

- **Every error carries a typed reason.** It is returned as a value or raised as a typed exception, as each language's conventions say. The boundary layer translates it into a stable code that survives client upgrades.
- **Every error is handled or explicitly propagated.** Swallowing an error is a bug.
- **Retry policies are explicit and bounded:** max attempts, backoff schedule, jitter.
- **Never log a secret.** Errors that carry data scrub anything that could be a credential.

### Make invalid states unrepresentable

- Use the type system. Tagged ID types (`Id<Tag>` newtypes, branded strings) catch wrong-ID bugs before the code runs. The same pattern fits units: `Cents`, `Seconds`, `Bytes`.
- Model state with enums or tagged unions, not free strings; match exhaustively with no fallthrough.
- Use non-empty collection types where at least one element is required, and pre-validated string types (`Email`, `Url`) for any string with structure.

## Limits and bounds

Every limit is **declared as a named constant**, named with its units, and referenced everywhere it applies. No magic numbers.

Each limit names the domain it bounds: request body size, header size, frame payload, queue depth, retry count, per-user concurrency, token TTL, collection cardinality. That a limit exists is non-negotiable; its value belongs to the app and lives in the per-package specs, not here.

Reaching a limit is an **observable event**: log it structured, increment a counter, and where appropriate emit a warning event. Reaching a hard limit rejects the input or backpressures the producer; it never silently drops.

## Guidelines for AI agents

1. **Tiger Style applies to you too.** Defensive validation and explicit limits are not optional, even on a small change.
2. **Add assertions as you go.** Code you add or touch keeps the average of at least two meaningful assertions per function.
3. **No silent error swallowing.** Every error is handled. Every match on a tagged union is exhaustive.
4. **Stay inside the architecture.** Adding I/O directly to a core module is the most common slip. Define a port, implement an adapter, call into it.
5. **Do not add backwards-compat shims.** If a type changes, change every caller.
6. **Test positive and negative space together.** A new feature ships with tests for what it accepts *and* what it rejects.
7. **Limits are explicit.** A new loop, queue, retry, cache or buffer ships with a named constant for its bound in the same change.
8. **No comments that paraphrase the code.**

> Drop item 5 if the repo publishes an API that outside callers depend on.

## Definition of done

- The behaviour is exercised by a test (unit, integration or end-to-end as appropriate).
- Every new validation path has **negative-space tests**.
- New and touched code averages at least two meaningful assertions per function.
- Every new bound is a named constant in the relevant module.
- The change description lists what changed at the architecture level.
