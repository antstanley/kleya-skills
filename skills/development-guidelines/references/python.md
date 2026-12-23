# Python base

## Toolchain

| Tool | Version / channel | Notes |
|---|---|---|
| Python | pinned minor | pinned in `.python-version` / `pyproject.toml` |
| package manager | latest | name the one in use (uv, Poetry, pip-tools) |
| linter + formatter | latest | name the one in use (Ruff covers both; or Black + Flake8) |
| type checker | latest | mypy or pyright, in strict mode |
| test runner | latest | pytest (or name the one in use) |

## Python conventions

### Formatting and linting

- The linter runs with a documented rule set.
- The strict type checker runs clean before commit.

### Code style

- **Type-annotate everything public.** No untyped public function; no implicit `Any`. The checker forbids `Any` where avoidable.
- **Frozen value objects:** `@dataclass(frozen=True)`, `attrs.frozen`, or a Pydantic model with `frozen=True`, so mutation raises rather than corrupting state.
- **Enums for state, not strings.** Match exhaustively, with `typing.assert_never` (Python 3.11+) in the default branch so the type checker flags an unhandled case.
- **Validate at boundaries.** Inbound JSON is parsed through a validation model (Pydantic, attrs + validators, or msgspec) into a typed object. No trusting a raw `dict`.
- **Raise typed exceptions.** Catch the narrowest type, then handle it or re-raise. Never a bare `except:`.
- **No mutable default arguments.** Default to `None` and construct inside the function.

### Naming

- `snake_case` for functions, variables and modules; `PascalCase` for classes; `SCREAMING_SNAKE_CASE` for module-level constants.
- A single leading underscore marks module-private names; respect it.

### Testing

- End-to-end tests carry a pytest marker that the default run excludes.
- **Property tests** (Hypothesis) for state-machine logic and parsers.
- Where a clock cannot be injected, use a freezegun-style fake.

### Documentation

- Public functions, classes and modules carry docstrings stating purpose and contract.
- A package's entry module is its `__init__.py` (or top module).

## Definition of done

> Commands: the linter, the formatter's check mode, the strict type checker, the test runner.
