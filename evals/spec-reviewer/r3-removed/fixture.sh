. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
change 2026-05-21-remove_body_limit.md "Remove the body limit" Accepted <<'X'
Notes will have no length limit.

## Motivation

Users lose text when a long note is rejected.

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/00-overview.md`](../00-overview.md) | Remove the Limits section |

## Proposed changes

### `.specs/00-overview.md` → Limits (Remove)

Current text, deleted with its heading:

> `MAX_BODY_LENGTH` is 500 UTF-16 code units (`body.length`). `POST /notes` throws an error for a longer body.

## Implementation notes

1. Delete `MAX_BODY_LENGTH` from `src/note.ts`.
2. Delete the length check from `src/routes.ts`.
X
edit src/routes.ts '/body too long/d
s/MAX_BODY_LENGTH, //'
edit src/note.ts '/MAX_BODY_LENGTH/d'
