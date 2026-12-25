# Form R1: does a change spec fit the spec pages?

Use this for one change spec in `.specs/changes/`. It must point at pages, headings, and text that really exist, and it must not contradict anything that stays true after the change.

Do the steps in order. Write down each step before you start the next one.

**Stop first if there is nothing to change yet.** If every page that the change spec names has the status `Draft` and describes something that has no code, do not fill in the form and do not give a verdict. Say that the spec is still an unbuilt draft, so the change belongs in the pages themselves. Suggest that `spec-creator` puts it there and deletes the change spec.

## Step 1: Say what the change is

Read the whole change spec. Read every spec page in the project that could be about the same thing, and the `canonical-types.schema.json` files.

```
CHANGE SPEC: <path>
CHANGE: <one sentence. What will be different?>
PAGES READ: <every spec page you read>
PAGES NOT READ: <pages that the specs point to but you could not open, or NONE>
```

## Step 2: Check every target

A target is a row in the `Affected spec pages` table, or a block under `Proposed changes`. If a row and a block are about the same section, write one block for both.

```
TARGET <number>: <page> -> <heading> (<Add, Modify, or Remove>)
  PAGE EXISTS: <YES or NO>
  HEADING EXISTS: <YES or NO>
  ON THE PAGE NOW: <copy the text that the change replaces or removes. For Add, copy any text that already says the same, or write NOTHING>
  RESULT: <OK, BROKEN, STALE, or DUPLICATE>
```

| RESULT | Use it when |
| --- | --- |
| BROKEN | The page or the heading does not exist. Look for a page or heading with a new name, and say what it is |
| STALE | Modify or Remove, and the page does not have the text that the change spec says it has now |
| DUPLICATE | Add, and the page already says this |
| OK | None of these |

Three special cases:

- **The change spec says that it creates a new page or a new section.** Then NO is right, and the result is OK. If it already exists, the result is DUPLICATE.
- **A Modify or Remove block does not copy the text it replaces.** Find the text that it means. If you find it, the result is OK. Write `NO QUOTE` after it, and add a SUGGESTIONS line in Step 8: copy the current text into the block.
- **The target is a schema file.** It has types, not headings. Check only that the file exists. Step 4 checks the rest.

Then compare the table with the blocks. Write one line for each problem, or `TABLE AND BLOCKS MATCH`:

- `COVERAGE GAP: <page> is in the table, but no block changes it.` The `Type changes` part counts as the block for a schema file.
- `UNLISTED TARGET: <page> has a block, but it is not in the table.`

## Step 3: Look for contradictions

A change can break a page that it does not mention. For each name, route, field, limit, or rule that the change adds, changes, or removes, search **all** spec pages for it and for things that depend on it. Write one block:

```
CHANGED: <the thing>
  NOW: <copy what the spec says today, or NOTHING>
  AFTER: <copy what the change spec says>
  WHO DEPENDS ON IT: <page:line and the copied words, for every other place, or NOBODY>
  STILL TRUE AFTER THE CHANGE: <YES, NO, or UNKNOWN, and why>
```

- Write NO if a sentence that stays on a page is false after the change. Look also for general rules, such as "a note never changes" or "every route needs a login".
- The blocks say what will be true after the merge. A status of `Implemented` or a date inside a block is not a contradiction, even if the code does not exist yet.
- Write UNKNOWN if a page that has rules for this thing is in PAGES NOT READ.

Then check the change spec against itself. Do two blocks disagree? Do the text and the types disagree about a name or a type? Write `AGREES WITH ITSELF: <YES, or NO and the two places>`.

## Step 4: Check the types

Skip this step if the change spec has no `Type changes` part. Write one line for each question:

```
LINKS: <does every $ref point to a type that exists? OK, or UNRESOLVED: which>
FIELDS KEPT: <copy the field names of each changed type from the schema today, then from the change spec. OK, or DROPPED: a field that is gone and nobody said why>
FIELDS ADDED: <OK, or DUPLICATE: a new field that the schema already has>
TYPES AND TEXT: <is every type in the text, and is every new entity in the types? OK, or ORPHAN: which>
```

## Step 5: Check the merge plan

Look for a step that cannot be done: it names a page, a section, or a type that no block or type in this change spec covers. Write `MERGE GAP: <the step and why>`, or `MERGE PLAN WORKS`.

Do not write a MERGE GAP for a design question that the change spec could also answer, or for a missing merge step that is routine. Those are notes.

## Step 6: Get the verdict

Start at row 1. Stop at the first row that is true. That row is your verdict.

| Row | Did you write any of these? | Verdict |
| --- | --- | --- |
| 1 | BROKEN, STALE, UNRESOLVED, DROPPED, STILL TRUE is NO, or AGREES WITH ITSELF is NO | INCONSISTENT |
| 2 | DUPLICATE, COVERAGE GAP, UNLISTED TARGET, ORPHAN, or MERGE GAP | CONCERNS |
| 3 | UNKNOWN, or a page in PAGES NOT READ | LIKELY_CONSISTENT |
| 4 | None of the above | CONSISTENT |

CONFIDENCE is `high` if you read every page and every block. In all other cases it is `medium`, or `low` if you had to guess what the change spec means.

## Step 7: Write your notes

Write everything else here: open design questions, format problems, and what you did not check. You cannot add notes after Step 8.

Fix the change spec, not the spec pages. The pages say what is true today.

## Step 8: End your answer

End with exactly this block. Write nothing after it. Write one SUGGESTIONS line for each problem from Step 6, and one for each NO QUOTE.

```
VERDICT: <CONSISTENT, LIKELY_CONSISTENT, CONCERNS, or INCONSISTENT>
CONFIDENCE: <high, medium, or low>
SUMMARY: <one sentence that says why>
SUGGESTIONS:
- <where, and what to change there, or NONE>
```

---

## Example

`.specs/changes/2026-05-21-add_tags.md` adds a `Tag` to entries. Its table lists `01-domain-model.md` and `04-persistence.md`. The second page is now called `04-persistence-and-export.md`. It says: "An export contains every field of an entry."

```
CHANGE SPEC: .specs/changes/2026-05-21-add_tags.md
CHANGE: An entry can have tags, and tags are stored in their own object store.
PAGES READ: 01-domain-model.md, 04-persistence-and-export.md, canonical-types.schema.json
PAGES NOT READ: NONE

TARGET 1: 01-domain-model.md -> Entities (Add)
  PAGE EXISTS: YES
  HEADING EXISTS: YES
  ON THE PAGE NOW: NOTHING
  RESULT: OK
TARGET 2: 04-persistence.md -> Object stores (Add)
  PAGE EXISTS: NO. It is now 04-persistence-and-export.md
  HEADING EXISTS: YES, on the renamed page
  ON THE PAGE NOW: NOTHING
  RESULT: BROKEN
TABLE AND BLOCKS MATCH

CHANGED: Entry gets the field tagIds
  NOW: "An Entry has id, body, and createdAt."
  AFTER: "An Entry has id, body, createdAt, and tagIds."
  WHO DEPENDS ON IT: 04-persistence-and-export.md:22, "An export contains every field of an entry."
  STILL TRUE AFTER THE CHANGE: YES, the export takes all fields, so it takes tagIds too
CHANGED: Tag
  NOW: NOTHING
  AFTER: "A Tag has id, name, and createdAt."
  WHO DEPENDS ON IT: NOBODY
  STILL TRUE AFTER THE CHANGE: YES
AGREES WITH ITSELF: YES

LINKS: OK
FIELDS KEPT: today id, body, createdAt. Change spec id, body, createdAt, tagIds. OK
FIELDS ADDED: OK
TYPES AND TEXT: OK

MERGE GAP: step 1 changes 04-persistence.md, which does not exist.

NOTES: The change spec does not say if two tags can have the same name.

VERDICT: INCONSISTENT
CONFIDENCE: high
SUMMARY: The change itself fits, but one block targets a page that was renamed.
SUGGESTIONS:
- Affected spec pages, the Object stores block, and the Merge plan: change 04-persistence.md to 04-persistence-and-export.md.
```
