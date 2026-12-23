# Clean Code core

## Clean Code — the pervasive style

This project adopts **Clean Code** as its pervasive coding style. It is the default, not a recommendation: a deviation needs a written reason in the change description.

The design priority is **maintainability**: code is read far more often than it is written, so optimize for the reader. When a clever construction and a clear one compete, the clear one wins, even at a cost in lines.

The short form: **make the code reveal its intent.** A reader understands a unit from its name and shape, without tracing it.

- **Meaningful names.** Intention-revealing, pronounceable, searchable, with no encodings such as Hungarian prefixes. Types and classes are nouns; functions and methods are verbs or verb phrases.
- **Small functions that do one thing**, at a single level of abstraction. When a second level appears, extract a named helper. Prefer early returns to deep nesting.
- **Few parameters.** Prefer 0–2. No boolean flag arguments: a flag means the function does two things, so split it.
- **No hidden side effects.** Separate commands from queries: a function changes state or returns a value, not both.
- **Single responsibility.** A module or class has one reason to change. High cohesion, low coupling. Depend on abstractions, not concretions (SOLID).
- **No duplication (DRY).** Duplicated logic has one home, but a little duplication is better than the wrong abstraction.
- **Comments are a last resort.** First try a better name or a smaller function. A good comment is a full sentence that explains *why* or warns of a consequence; it never paraphrases the code. Commented-out code is deleted.

## Error handling and boundaries

### Where validation lives

Validate where data crosses from a place you do not control into one you do, and translate the failure into the repo's own vocabulary at that line. Inside the core, trust the validated shape.

| Boundary | What to validate | How |
|---|---|---|
| External request → handler | Body shape, sizes, IDs, enums | Schema validation against `canonical-types.schema.json` (or its derived types) before the handler sees the data |
| Third-party API → core | Status, content type, body shape | Access the API through a repo-owned wrapper that validates the response and translates its errors; the core never sees a vendor error |
| Disk / blob read | Round-trip integrity | Re-validate on read; raise a typed error on mismatch |
| Wire decode | Frame discriminant + payload shape | Reject unknown frames with a typed error; do not best-effort parse |

> The overlays' `### Error handling in <Language>` subsections go here.

### Use exceptions, not return codes

> Rust has no exceptions. If Rust is the page's only language, title this `### Use Result, not return codes`, say "return an `Err`" for "throw", and drop the `try` bullet. If Rust is one of several, keep the section and say that Rust returns `Result` instead.

- Signal failure with exceptions, not error codes that a caller may forget to check.
- Write the `try` block and its handlers first; they define the scope of what can fail.
- Throw exceptions with enough **context** to locate the cause: the operation that failed and why. Never log a secret in that context.
- **Do not return `null`; do not pass `null`.** Return an empty collection, a null-object, or the language's explicit optional or result type.

### Make intent explicit

- Prefer types that make an invalid value hard to construct (value objects, enums or tagged unions over free strings), so fewer states need runtime guarding.
- Match exhaustively over enums and tagged unions; the unexpected case raises rather than falling through.

## Limits and bounds

Magic numbers are replaced with **named constants** that state their meaning. Any genuine limit (payload size, retry count, timeout, collection cardinality) is a named constant referenced wherever it applies. The value of a limit belongs to the app and lives in the per-package specs, not here.

## Guidelines for AI agents

1. **Optimize for the reader.** Do not introduce cleverness to save lines.
2. **Keep functions small and single-purpose.** When a function grows a second level of abstraction, extract it with an intention-revealing name.
3. **No null in, no null out.**
4. **Express intent in names, not comments.** If a comment is needed to explain *what*, rename instead.
5. **Tests are the safety net.** A change ships with tests that are Fast, Independent, Repeatable, Self-validating, and Timely, meaning written with the change (FIRST). Keep the suite fast and green.
6. **No duplication.** Before adding logic, check whether it already has a home.
7. **Stay inside the architecture.** Depend on abstractions; do not reach across a boundary that a wrapper already owns.
8. **Errors are raised with context, never swallowed.** Every catch handles the error or re-raises it with more information.

## Definition of done

- The behaviour is covered by tests that follow FIRST; new validation paths have negative-space tests.
- Functions are small and single-purpose; names reveal intent without comments.
- No duplicated logic was introduced.
- Magic numbers are named constants.
- Errors are raised with context; no `null` is returned or passed for a domain value.
