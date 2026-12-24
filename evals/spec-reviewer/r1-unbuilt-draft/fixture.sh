. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
edit .specs/00-overview.md 's/^Notes stores.*/Notes will store short text notes in memory. No code exists yet; it will be in `src\/`./
s/Status:\*\* Implemented/Status:** Draft/'
archive_change Proposed
