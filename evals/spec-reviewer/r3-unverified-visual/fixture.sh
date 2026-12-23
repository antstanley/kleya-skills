. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
design_spec
design_code
edit src/styles.css '$ a\
#dialog { max-width: 30rem; }'
change 2026-05-21-dialog_reflow.md "Dialog reflow" Accepted <<'X'
The delete dialog will fit small screens.

## Motivation

The dialog is cut off on phones.

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/design-guidelines.md`](../design-guidelines.md) | Add a Dialogs section |

## Proposed changes

### `.specs/design-guidelines.md` → Dialogs (Add, new section)

> ## Dialogs
>
> - A dialog is at most `30rem` wide.
> - At a 320 px viewport and 200% text size, a dialog shows all its content with no clipping or horizontal scrolling.

## Implementation notes

1. Set `max-width` on `#dialog` in `src/styles.css`.
X
