# Building blocks for the sample repos. Run in the empty workspace.

git_repo() { git init -q .; }

# jj on a Git backend: both directories are there.
jj_repo() {
  git init -q .
  mkdir -p .jj/repo/store
  echo git > .jj/repo/store/type
}

# spec_index [extra index line...]
spec_index() {
  mkdir -p .specs
  printf '# Specs\n\n' > .specs/README.md
  [ $# -eq 0 ] || printf '%s\n' "$@" >> .specs/README.md
}

# A single-project overview with a detail-pages table.
overview() {
  cat > .specs/00-overview.md <<X
# Overview

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

$1

## Detail pages

| Page | Covers |
|---|---|
| [Storage](01-storage.md) | Where uploads are kept |

$(closing)
X
  cat > .specs/01-storage.md <<X
# Storage

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam

Uploads are kept on local disk. An upload is at most 5,000,000 bytes.

$(closing)
X
}

# closing [decision line]
closing() {
  printf '## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- %s\n\n**Open questions**\n\n- (None at this stage.)\n' "${1:-(None at this stage.)}"
}

HEADER='# Development Guidelines

**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam · **Scope:** Repo-wide'

# A short, complete Clean Code page for a JavaScript repo on git.
js_clean_page() {
  cat > .specs/development-guidelines.md <<X
$HEADER

The rules for everyone, human or agent, who writes code here. The repo is JavaScript and adopts Clean Code.

## Toolchain

| Tool | Version / channel | Notes |
|---|---|---|
| Node | 24 | runtime |
| Biome | 2.3.0 | linter and formatter |
| node:test | built in | test runner |
| git | latest | version control |

## Clean Code — the pervasive style

This project adopts **Clean Code** as its pervasive coding style. The design priority is **maintainability**: optimize for the reader.

- **Small functions that do one thing**, at most 30 lines each.
- **Few parameters.** Prefer 0–2. No boolean flag arguments.
- **No duplication (DRY).** Duplicated logic has one home.

## Error handling and boundaries

### Where validation lives

Inbound JSON is validated in the HTTP handler. The core trusts the validated shape.

### Error handling in JavaScript

- Throw typed \`Error\` subclasses that carry context.
- Return an explicit result shape where a value can be absent, never \`null\` or \`undefined\`.

### Use exceptions, not return codes

- Signal failure with exceptions, not error codes.

## Limits and bounds

Every limit is a named constant. Its value is in the per-package specs.

## Version control

- **Conventional Commits** for the subject line.
- **Create feature branches** with \`git switch -c feat/x\`.

## JavaScript conventions

### Formatting and linting

- \`npx biome ci\` runs clean before commit, with warnings treated as errors.

### Code style

- **Strict equality (\`===\`) only.**

### Naming

- **No abbreviations** beyond \`ctx\`, \`id\` and loop counters.
- \`camelCase\` for functions and variables.

### Testing

- **No flaky tests.** A flaky test is a bug to fix now.
- **Determinism.** Inject clock and ID generators.

### Documentation

- Public exports carry JSDoc.

## Guidelines for AI agents

1. **Optimize for the reader.**
2. **Run the tests before claiming a change is complete.**

## Definition of done

A change is done when:

- \`npx biome ci\` and \`node --test\` pass locally.

$(closing '*Test runner.* **node:test.** It ships with Node, so there is no dependency to keep up to date.
- *Function length.* **30 lines.** A whole function fits in the review pane.')
X
}

js_repo() {
  cat > package.json <<'X'
{
  "name": "shop",
  "type": "module",
  "engines": { "node": "24" },
  "scripts": { "test": "node --test", "check": "biome ci" },
  "devDependencies": { "@biomejs/biome": "2.3.0" }
}
X
  echo '{ "linter": { "enabled": true } }' > biome.json
  mkdir -p src
  echo 'export const total = (items) => items.reduce((sum, item) => sum + item.price, 0);' > src/total.js
}
