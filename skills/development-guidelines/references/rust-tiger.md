# Rust, Tiger Style overlay

### Assertions in Rust

- Use `assert!` and `assert_eq!` liberally in core code; they stay enabled in release builds. `debug_assert!` is compiled out of release builds, so it never guards an invariant that production relies on.
- **Pair assertions.** For every property worth enforcing, find at least two independent paths to enforce it. For example, assert validity at write time and re-validate at every read site that mutates state from it.
- **Assert positive and negative space:** what you expect, and what you do not.
- **Compile-time assertions** for size and layout invariants: `const _: () = assert!(size_of::<Foo>() == 32);`.
- **Split compound assertions.** `assert!(a); assert!(b);` over `assert!(a && b);`, so a failure points at the broken condition.
- **No `unwrap()` / `expect()` in production paths.** Tests, init-only code and one-off scripts may use them; an init-time `expect()` carries a reason string.
- **No `panic!` for control flow.** Panics signal programmer error only.

## Rust conventions

### Code style

- **Split long functions** by extracting pure helpers and centralising control flow in the parent ("push `if`s up, push `for`s down").
- **Simpler return types win:** `()` > `bool` > integer > `Option<T>` > `Result<T, E>`.
- **Prefer an explicit `match`** to `.map().and_then().ok_or()` chains when control flow is non-trivial.
- **Pass large structs by reference:** take `&T` when the value is over 16 bytes and not moved.
- **Calculate variables close to their use.** No dead bindings, no aliasing; state has one home.
- **State invariants positively:** `if index < length` over `if index >= length` when expressing the holding case.

### Naming

- **Helpers are prefixed with the parent function's name** to show call history. Callbacks go last in parameter lists.
