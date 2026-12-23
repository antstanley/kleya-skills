# Python, Tiger Style overlay

### Assertions in Python

- Use an `invariant(condition, message)` helper that **raises unconditionally** (`if not condition: raise ...`), not the bare `assert` statement, which CPython strips under `-O`. Bare `assert` is for test bodies only.

## Python conventions

### Code style

- **Exceptions carry structured fields** as well as a type, so the boundary layer can translate them into stable codes.
