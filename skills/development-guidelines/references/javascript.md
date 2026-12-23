# JavaScript base

For JavaScript without a TypeScript layer.

> JavaScript has no static types, so wherever a style core says "use the type system", write the rule in terms of JSDoc types and schema checks at the boundary.

## Toolchain

| Tool | Version / channel | Notes |
|---|---|---|
| Node | LTS | runtime |
| linter | latest | name the one in use (ESLint, oxlint, Biome) |
| formatter | latest | name the one in use (Prettier, Biome, oxfmt) |
| type check | pinned minor | TypeScript's `tsc`, checking JSDoc types |
| test runner | latest | name the one in use (node:test, vitest, jest) |
| schema validator | latest | runtime validation: Valibot, Zod, Ajv |

## JavaScript conventions

### Formatting and linting

- The linter enables the rules that catch what a type system would: `no-undef`, `eqeqeq`, `no-implicit-coercion`, `consistent-return`.

> Those are ESLint's names. Use the equivalents if the repo's linter names them differently.

### Code style

- **Strict mode everywhere:** ES modules, which are always strict, or `"use strict"`.
- **`const` by default, `let` only when reassigned, never `var`.**
- **Strict equality (`===`) only.** No implicit coercion; convert explicitly.
- **Validate at boundaries.** Inbound JSON is parsed and validated through a schema validator into a known shape. No trusting `JSON.parse` output.
- **Cheap static checking.** Public functions carry JSDoc type annotations (`@param`, `@returns`), and CI runs `tsc --noEmit --checkJs`.
- **No silent fallthrough.** A `switch` over a tagged value has a `default` that throws on the unexpected case.
- **Brace every block** unless it fits on one line. Split compound conditions when they check different things.

### Naming

- `camelCase` for functions and variables, `PascalCase` for classes and constructors, `SCREAMING_SNAKE_CASE` for module-level constants.

### Testing

- Every validation path has a negative-space test; no compiler rejects a bad shape.

### Documentation

- Public exports carry JSDoc with types; the JSDoc is the contract a consumer reads.

## Definition of done

> Commands: the linter, the formatter's check mode, `tsc --noEmit --checkJs`, the test runner.
