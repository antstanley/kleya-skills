# JavaScript, Tiger Style overlay

### Assertions in JavaScript

- Use a small `invariant(condition, message)` helper that throws on a false condition; treat it the way Rust treats `assert!`.
- **Validation is the type system.** Every value crossing a boundary is validated against a schema before use: function arguments at module edges, inbound JSON, query params, environment config.
- Freeze constants and config objects with `Object.freeze`, so accidental mutation throws. The freeze is shallow, so freeze nested objects too.

## JavaScript conventions

### Code style

- **Errors are values where that reads clearly.** Otherwise throw typed `Error` subclasses and handle them at a defined layer.
