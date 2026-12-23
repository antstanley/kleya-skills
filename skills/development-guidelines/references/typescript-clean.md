# TypeScript, Clean Code overlay

### Error handling in TypeScript

- Throw typed `Error` subclasses that carry context.
- **The no-`null` rule covers `undefined` too.** TypeScript has no built-in optional or result type, so return a discriminated union where a value can be absent.
