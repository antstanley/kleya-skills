# TypeScript base

## Toolchain

| Tool | Version / channel | Notes |
|---|---|---|
| TypeScript | pinned minor (minor releases can break) | strict mode, see conventions |
| Node | LTS | dev server / tooling runtime |
| linter | latest | name the one in use (oxlint, ESLint, Biome) |
| formatter | latest | name the one in use (oxfmt, Prettier, Biome) |
| test runner | latest | name the one in use (vitest, node:test, jest) |

## TypeScript conventions

### Formatting and linting

- `tsc --noEmit` runs clean before commit; most test runners and bundlers strip types without checking them.

> Name the framework's own checker, such as `svelte-check` or `vue-tsc`, where the repo uses one.

### Code style

- **No `any`.** Use `unknown` plus narrowing, or a typed parser. Casts are bugs unless justified in a comment.
- **Strict compiler settings are load-bearing:** `strict`, plus `noUncheckedIndexedAccess` and `exactOptionalPropertyTypes`, which `strict` does not include.
- **Domain types are imported from one shared package**, never hand-redefined in app code.
- **Validate at boundaries.** Inbound JSON (responses, frames, query params) is parsed through a schema validator (Valibot, Zod or equivalent) into the typed shape. No `JSON.parse(...) as Foo`.
- **No silent fallthrough.** A `switch` over a discriminated union ends with `assertNever(x)`, a helper that takes `never`, so the compiler enforces exhaustiveness.
- **Brace every block** unless it fits on one line. Split compound conditions when they check different things.

### Naming

- `camelCase` for functions and variables, `PascalCase` for types and classes, `SCREAMING_SNAKE_CASE` for module-level constants.

### Documentation

- Public exports of shared packages carry doc comments.

## Definition of done

> Commands: the linter, the formatter's check mode, `tsc --noEmit`, the test runner.
