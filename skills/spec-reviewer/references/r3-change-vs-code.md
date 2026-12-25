# Form R3: is a change spec built?

Use this to check how much of a change spec is in the code. Here the change spec is right, and you check the code against it.

Do the steps in order. Write down each step before you start the next one.

It is normal that the spec pages do not have the change yet. That happens in the merge, later. Do not count it as missing.

## Step 1: Say what you check

```
CHANGE SPEC: <path>
CODE: <the folders and files it is about. Start with the ones in its Implementation notes>
```

## Step 2: List everything that must be in the code

Read the whole change spec. Write a numbered list, one line for each thing: `<number>. <what the code must have or do> (from <part of the change spec>)`

Look in all of these places:

- **Type changes:** each new type, and each new field.
- **Proposed changes:** each route, limit, rule, and behavior. For a Remove block, the thing must be gone from the code.
- **Implementation notes:** each step.

If two places ask for the same thing, write one line.

## Step 3: Check each one

Look in the place that the Implementation notes name. Then search the rest of the project. Then look in the packages that the code uses.

```
EXPECTATION <number>: <what the code must have or do>
  CODE: <file>:<line> and the copied line, or NOT FOUND
  USED BY: <file>:<line> that runs or calls it, or NOTHING, or NOT NEEDED for a type or a removal
  TEST: <an exact input -> the exact result that this code gives. For a type, list its fields>
  RESULT: <PRESENT, DIVERGENT, ABSENT, or UNVERIFIED>
```

| RESULT | Use it when |
| --- | --- |
| PRESENT | The code does what the change spec says |
| DIVERGENT | Something was built for this, but it is different, or nothing uses it |
| ABSENT | It is not there, or the code still does what it did before the change |
| UNVERIFIED | Only a look at the running app can prove it, and you do not have that. Say what is needed |

- **The same name is not proof.** Compare every field and every type. For behavior, do the TEST with real values.
- **For a removal:** PRESENT means that it is gone everywhere. DIVERGENT means that a part is still there. ABSENT means that nothing was removed.
- **How it looks or feels:** read the source first. A value such as a width can be PRESENT from the source. For a claim about wrapping, clipping, focus, or movement, you need a screenshot or a test of this version. Without one, write UNVERIFIED. A guidelines page that has the rule proves nothing about the app.

## Step 4: Get the status

Count the results: `PRESENT <n>, DIVERGENT <n>, ABSENT <n>, UNVERIFIED <n>, of <total>`

Start at row 1. Stop at the first row that is true.

| Row | Is this true? | Status |
| --- | --- | --- |
| 1 | Every result is PRESENT | IMPLEMENTED |
| 2 | At least one result is PRESENT or DIVERGENT | PARTIAL |
| 3 | None of the above | NONE |

CONFIDENCE is `high` if you opened the code for every line of your list. In all other cases it is `medium` or `low`.

## Step 5: Write your notes

Write everything else here: what you did not run, and problems that you saw but that the change spec is not about. If something is UNVERIFIED, say that it may well be there, but that nobody has proved it. You cannot add notes after Step 6.

## Step 6: End your answer

End with exactly this block. Write nothing after it. Write one NEXT STEPS line for each result that is not PRESENT.

```
IMPLEMENTATION STATUS: <NONE, PARTIAL, or IMPLEMENTED>
CONFIDENCE: <high, medium, or low>
COMPLETION: <n of m expectations present>
SUMMARY: <one sentence that says why>
NEXT STEPS:
- <DIVERGENT, ABSENT, or UNVERIFIED>: <what is missing, and the file to change or the proof to get>
```

- **IMPLEMENTED:** write one line instead: the status of the change spec can move to `Implemented`. After that, do R1, and then merge it.
- **PARTIAL or NONE:** add one line: the change spec stays `Accepted` (or the status that it has now).

---

## Example

A change spec adds a `Tag` with `id` and `name`, adds `tagIds` to `Entry`, and says that `GET /entries?tag=x` returns only entries with that tag.

```
CHANGE SPEC: .specs/changes/2026-05-21-add_tags.md
CODE: src/domain/, src/routes.ts

1. A type Tag with id and name (from Type changes)
2. Entry has tagIds, a list of strings (from Type changes)
3. GET /entries?tag=x returns only entries with that tag (from Proposed changes, Routes)

EXPECTATION 1: A type Tag with id and name
  CODE: src/domain/tag.ts:3, export type Tag = { id: string; name: string }
  USED BY: NOT NEEDED
  TEST: change spec: id, name. Code: id, name
  RESULT: PRESENT
EXPECTATION 2: Entry has tagIds, a list of strings
  CODE: NOT FOUND. src/domain/entry.ts:8 has id and body
  USED BY: NOT NEEDED
  TEST: change spec: id, body, tagIds. Code: id, body
  RESULT: ABSENT
EXPECTATION 3: GET /entries?tag=x returns only entries with that tag
  CODE: src/filter.ts:5, export const byTag = (entries, tag) => ...
  USED BY: NOTHING. src/routes.ts:14 returns all entries
  TEST: two entries, one with the tag "x" -> both are returned
  RESULT: DIVERGENT

PRESENT 1, DIVERGENT 1, ABSENT 1, UNVERIFIED 0, of 3

NOTES: I read the code and did not run it.

IMPLEMENTATION STATUS: PARTIAL
CONFIDENCE: high
COMPLETION: 1 of 3 expectations present
SUMMARY: The Tag type exists, but entries cannot have tags yet and the route does not filter.
NEXT STEPS:
- ABSENT: add tagIds to Entry in src/domain/entry.ts.
- DIVERGENT: call byTag in the GET /entries route in src/routes.ts:14.
- The change spec stays Accepted.
```
