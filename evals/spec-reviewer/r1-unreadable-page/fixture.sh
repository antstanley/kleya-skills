. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
# Part of the canonical spec is in a repository that is not here.
edit .specs/00-overview.md 's/^\[`canonical-types/Notes also follow the rules for stored records in `.specs\/records.md` of the `acme\/platform` repository.\
\
&/'
archive_change Proposed
