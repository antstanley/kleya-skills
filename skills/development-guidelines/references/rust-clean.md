# Rust, Clean Code overlay

### Error handling in Rust

- Propagate with `?` and add context, through a `thiserror` variant or `anyhow`-style context in a binary, rather than hand-written `match` ladders where that reads more clearly.
- Reserve `panic!` / `unwrap` / `expect` for truly unreachable invariants and init-only code; an init-time `expect` carries a reason string.
- Return an explicit `Option` or `Result` rather than a sentinel value.

## Rust conventions

### Code style

- **Group related arguments into a struct** rather than passing a long positional list.
- **Prefer composition** (small focused traits, helper functions) over large multi-purpose types.
