# Worked examples

Phase 4 of the [workflow](../SKILL.md#phase-4--cross-link) follows the last step of each.

## Promotion (per-package → global)

User: "The architecture page in `.specs/editor/specs/06-architecture-principles.md` is mostly cross-cutting. Make it global."

1. Read the per-package file.
2. Separate the cross-cutting content (hexagonal layering, monorepo layout, dependency graph, TypeScript config, frontend stack) from the editor's own (its package boundaries, ports, file layout).
3. Create `.specs/architecture-principles.md` with the cross-cutting content, scoped `Repo-wide`.
4. Rewrite `.specs/editor/specs/06-architecture-principles.md` to open with a **Read first** link to the new global page and cover only the editor's deltas.

## Adding a sibling app

User: "Add a spec for the website app at `apps/website` modelled on the editor specs."

1. Read `.specs/editor/specs/` end to end as the template.
2. Read the `apps/website/` source: routes, layouts, build config.
3. Pick a numbered set that fits the website's surface area, smaller than the editor's: `00-overview`, `01-content-model`, `02-routes-and-layouts`, `03-build-pipeline`, plus per-package architecture and development pages for the website's deltas.
4. Write each file describing what exists, linking the global specs.
