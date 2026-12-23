. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
archive_change Proposed
# It also creates a page, which is absent from the spec set on purpose.
edit .specs/changes/2026-05-21-archive_notes.md 's/^| \[`canonical-types/| Adds `.specs\/01-archiving.md` | New page: the rules for archived notes |\
&/
s/^## Type changes/### `.specs\/01-archiving.md` (Add, new page)\
\
> # Archiving\
>\
> **Status:** Implemented · **Date:** 2026-05-21 · **Owner:** Sam\
>\
> An archived note is a `Note` with an `archivedAt`; see [the overview](00-overview.md).\
>\
> ## Rules\
>\
> - Archiving a note keeps its `id`, `body` and `createdAt`.\
> - Archiving it again sets `archivedAt` to the later time.\
> - No route restores an archived note.\
>\
> ## Assumptions and open questions\
>\
> **Assumptions**\
>\
> - (None at this stage.)\
>\
> **Decisions**\
>\
> - (None at this stage.)\
>\
> **Open questions**\
>\
> - (None at this stage.)\
\
&/'
