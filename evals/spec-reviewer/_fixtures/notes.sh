# A tiny notes service: one spec page, its schema, two source files, and an
# optional change spec that adds archiving. Each case calls what it needs, then
# plants one difference with `edit`.
set -e

# edit <file> <sed expression>: fails if the expression changes nothing.
edit() {
  sed "$2" "$1" > "$1.new"
  if cmp -s "$1" "$1.new"; then echo "edit changed nothing: $1: $2" >&2; exit 1; fi
  mv "$1.new" "$1"
}

# page <file> <title> [open question]: the body is read from stdin.
page() {
  mkdir -p "$(dirname "$1")"
  {
    printf '# %s\n\n**Status:** Implemented · **Date:** 2026-05-01 · **Owner:** Sam\n\n' "$2"
    cat
    printf '\n## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- (None at this stage.)\n\n**Open questions**\n\n- %s\n' "${3:-(None at this stage.)}"
  } > "$1"
}

# index <file relative to .specs/> <title>: adds a page to the README. Index change specs last.
index() {
  mkdir -p .specs
  [ -f .specs/README.md ] || printf '# Specs\n\n' > .specs/README.md
  printf -- '- [%s](%s)\n' "$2" "$1" >> .specs/README.md
}

notes_spec() {
  index 00-overview.md "Notes overview"
  index canonical-types.schema.json "Types"
  page .specs/00-overview.md "Notes overview" <<'X'
Notes stores short text notes in memory. Its code is in `src/`.

## Entities

A `Note` (`src/note.ts`) has:

- `id`: string
- `body`: string
- `createdAt`: ISO 8601 timestamp string

[`canonical-types.schema.json`](canonical-types.schema.json) holds its schema.

## Routes

`src/routes.ts` exports `routes`, which maps each route to its handler. The host application serves them.

- `GET /notes` returns every note.
- `POST /notes` creates a note from its body and returns it.

## Limits

`MAX_BODY_LENGTH` is 500 UTF-16 code units (`body.length`). `POST /notes` throws an error for a longer body.
X
  cat > .specs/canonical-types.schema.json <<'X'
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://notes.dev/schemas/canonical-types.schema.json",
  "$defs": {
    "Note": {
      "type": "object",
      "required": ["id", "body", "createdAt"],
      "additionalProperties": false,
      "properties": {
        "id": { "type": "string" },
        "body": { "type": "string" },
        "createdAt": { "type": "string", "format": "date-time" }
      }
    }
  }
}
X
}

notes_code() {
  mkdir -p src
  cat > src/note.ts <<'X'
export type Note = {
  id: string;
  body: string;
  createdAt: string;
};

export const MAX_BODY_LENGTH = 500;
X
  cat > src/routes.ts <<'X'
import { MAX_BODY_LENGTH, type Note } from './note';

const notes: Note[] = [];

export const routes = {
  'GET /notes': () => notes,
  'POST /notes': (body: string) => {
    if (body.length > MAX_BODY_LENGTH) throw new Error('body too long');
    const note: Note = { id: crypto.randomUUID(), body, createdAt: new Date().toISOString() };
    notes.push(note);
    return note;
  },
};
X
}

# change <file> <title> <status>: the sections up to the merge plan are read from stdin.
change() {
  mkdir -p .specs/changes
  grep -q '^## Change specs' .specs/README.md ||
    printf '\n## Change specs\n\nPending. Merged ones move to `changes/merged/`.\n\n' >> .specs/README.md
  index "changes/$1" "Change: $2"
  {
    printf '# Change: %s\n\n**Status:** %s · **Date:** 2026-05-21 · **Owner:** Sam · **Target:** Repo-wide\n\n' "$2" "$3"
    cat
    cat <<'X'

## Merge plan

1. Apply each Proposed changes block to its page and set that page's date to the merge date.
2. Fold any Type changes `$defs` into `.specs/canonical-types.schema.json`.
3. Create any new page named above and index it in `.specs/README.md`.
4. Set this file's status to `Merged` and add the merge date to its header.
5. Move this file to `.specs/changes/merged/` and add one `../` to each relative link.
6. Remove this file from `.specs/README.md`.

## Assumptions and open questions

**Assumptions**

- (None at this stage.)

**Decisions**

- (None at this stage.)

**Open questions**

- (None at this stage.)
X
  } > ".specs/changes/$1"
}

# archive_change <status>: consistent with notes_spec, and not built by notes_code.
archive_change() {
  change 2026-05-21-archive_notes.md "Archive notes" "$1" <<'X'
Users will be able to archive a note, which hides it from the list.

## Motivation

The list fills up with old notes, and there is no way to hide them.

## Affected spec pages

| Canonical page | Nature of change |
|---|---|
| [`.specs/00-overview.md`](../00-overview.md) | Entities: add `archivedAt`. Routes: hide archived notes; add the archive route |
| [`canonical-types.schema.json`](../canonical-types.schema.json) | Add `archivedAt` to `Note` |

## Proposed changes

### `.specs/00-overview.md` → Entities (Add)

> - `archivedAt`: ISO 8601 timestamp string, absent until the note is archived

### `.specs/00-overview.md` → Routes (Modify)

Current text:

> - `GET /notes` returns every note.

Becomes:

> - `GET /notes` returns every note that has no `archivedAt`.

### `.specs/00-overview.md` → Routes (Add)

> - `POST /notes/:id/archive` sets the note's `archivedAt` to the current time and returns the note. It throws an error for an unknown id.

## Type changes

```json
{
  "$comment": "Changed: Note gains the optional archivedAt.",
  "$defs": {
    "Note": {
      "type": "object",
      "required": ["id", "body", "createdAt"],
      "additionalProperties": false,
      "properties": {
        "id": { "type": "string" },
        "body": { "type": "string" },
        "createdAt": { "type": "string", "format": "date-time" },
        "archivedAt": { "type": "string", "format": "date-time" }
      }
    }
  }
}
```

## Implementation notes

1. Add `archivedAt` to `Note` in `src/note.ts`.
2. Filter `GET /notes` and add `POST /notes/:id/archive` in `src/routes.ts`.
X
}

# archive_code: notes_code with all of archive_change built.
archive_code() {
  notes_code
  edit src/note.ts 's/^  createdAt: string;/&\
  archivedAt?: string;/'
  edit src/routes.ts "s/() => notes,/() => notes.filter((note) => !note.archivedAt),/
s/^};/  'POST \/notes\/:id\/archive': (id: string) => {\\
    const note = notes.find((n) => n.id === id);\\
    if (!note) throw new Error('unknown note');\\
    note.archivedAt = new Date().toISOString();\\
    return note;\\
  },\\
};/"
}
