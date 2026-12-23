# Rust base

## Toolchain

| Tool | Version / channel | Notes |
|---|---|---|
| Rust | stable, pinned | pinned in `rust-toolchain.toml` |
| rustfmt | from the pinned toolchain | runs in CI and pre-push |
| clippy | from the pinned toolchain | `--all-targets --all-features` |
| test runner | cargo-nextest (or `cargo test`) | name the one CI runs |

## Rust conventions

### Formatting and linting

- `cargo fmt --all --check` is clean before commit.
- `cargo clippy --all-targets --all-features -- -D warnings` is clean before commit.
- `[workspace.lints.clippy]` (or `[lints.clippy]`) in `Cargo.toml` enables pedantic-adjacent lints, and `clippy.toml` sets their thresholds. Each opt-out carries a comment explaining why.

### Code style

- **Many small files.** A 1000-line `.rs` file is a smell.
- **No business logic in `main.rs` or in handlers.** Handlers parse, validate, call a core function, and serialise the result.
- **Explicit fixed-width integers** (`u32`, `u64`, `i32`, `i64`) for domain values. Avoid `usize`/`isize` across a serialisation boundary.
- **Errors are `Result`**, with one `Error` enum per crate (`thiserror` for derivation). `From` impls translate vendor errors at the boundary, so the core never sees a third-party error type.
- **No `unsafe`** outside an adapter that strictly needs it. Every `unsafe` block carries a `// SAFETY:` comment justifying each invariant it relies on.
- **`#[must_use]`** on builders and on functions whose result must not be ignored. `Result` already has it.

### Naming

- `snake_case` for functions, variables, modules and files; `UpperCamelCase` for types and traits; `SCREAMING_SNAKE_CASE` for constants and statics.
- **Acronyms are one word** in type names: `HttpClient`, not `HTTPClient`.
- `cfg` is also a standard short name.

### Testing

- Unit tests live in the module they test. Integration tests live in each crate's `tests/`. End-to-end tests are marked `#[ignore]`.
- **Property tests** (`proptest`) for state-machine logic and parsers.
- No `Instant::now()` or `SystemTime::now()` in test bodies.
- nextest does not run doctests, so `cargo test --doc` runs as well.

> Drop the nextest bullet if the repo uses `cargo test`.

### Documentation

- Public items in library crates carry doc comments.
- Each crate's `lib.rs` is its entry module, and also documents the ports the crate depends on.

## Definition of done

> Commands: the `cargo fmt` and `cargo clippy` commands above, the test runner, and `cargo test --doc` with nextest.
