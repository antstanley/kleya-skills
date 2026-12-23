# Python, Clean Code overlay

### Error handling in Python

- Raise specific exceptions with context, rooted in a small hierarchy under one project base exception.
- **Never return `None` as an error signal.** Raise, or return a result object whose meaning is unambiguous. Where absence is a normal outcome, the return type says so (`T | None`) and the type checker makes callers handle it.
- `None` as a default argument, replaced on the function's first line, is not passing `null`.
