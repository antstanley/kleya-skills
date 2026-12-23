. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/notes.sh"
notes_spec
notes_code
# Spec only: Tag. Different: the limit. Code only: Draft.
edit .specs/00-overview.md 's/^- `createdAt`.*/&\
\
A `Tag` (`src\/tag.ts`) has a `name`, a string. It is deferred for now./'
edit .specs/canonical-types.schema.json 's/^    "Note": {/    "Tag": { "type": "object", "required": ["name"], "properties": { "name": { "type": "string" } } },\
&/'
edit src/note.ts 's/= 500/= 5000/'
echo 'export type Draft = { body: string; savedAt: string };' > src/draft.ts
