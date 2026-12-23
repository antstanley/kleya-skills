# TypeScript, Tiger Style overlay

### Assertions in TypeScript

- Use a small `invariant(condition, message)` helper that throws on a false condition; treat it the way Rust treats `assert!`.

## TypeScript conventions

### Code style

- **Errors are values.** Prefer a typed result over throwing across module boundaries; throw only for programmer error (the `invariant` path).
