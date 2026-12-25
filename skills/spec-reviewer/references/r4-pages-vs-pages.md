# Form R4: do the spec pages contradict each other?

Use this to compare spec pages with each other. Do not check the code here. That is R2.

Do the steps in order. Write down each step before you start the next one.

## Step 1: Say what you compare

Read every spec page and every `canonical-types.schema.json`. Do not read change specs. They say what will change, so they may differ.

```
PAGES READ: <every page and schema>
PAGES NOT READ: <pages that the specs point to but you could not open, or NONE>
```

## Step 2: Find everything that more than one place talks about

Look for each name, field, type, route, limit, and rule. Search all pages for it. A page can also use other words for the same thing. Write one block for each thing that two or more places talk about:

```
THING: <the name, route, limit, or rule>
  PLACE 1: <page>:<line>, <copy the words>
  PLACE 2: <page>:<line>, <copy the words>
  CAN BOTH BE TRUE: <YES, NO, or UNKNOWN, and why>
```

Add PLACE 3 and more if you need them.

- A general rule and one case count as the same thing. "Every route needs a login" and "`GET /health` needs no login" cannot both be true.
- A package page may add a stricter rule, or a difference that it calls its own. That can be true, unless the page for the whole project says that packages may not change that rule.
- Two values with different conditions, such as "on phones" and "on desktops", can both be true.

## Step 3: Check links and types

Write one line for each problem, or `LINKS AND TYPES OK`:

- `BROKEN LINK: <page>:<line> points to <page or heading>, which does not exist.`
- `ORPHAN: <type> is in the schema but on no page`, or the other way round.

## Step 4: Get the verdict

Start at row 1. Stop at the first row that is true. That row is your verdict.

| Row | Did you write any of these? | Verdict |
| --- | --- | --- |
| 1 | CAN BOTH BE TRUE is NO | INCONSISTENT |
| 2 | BROKEN LINK or ORPHAN | CONCERNS |
| 3 | UNKNOWN, or a page in PAGES NOT READ | LIKELY_CONSISTENT |
| 4 | None of the above | CONSISTENT |

CONFIDENCE is `high` if you read every page to the end. In all other cases it is `medium` or `low`.

## Step 5: Write your notes

Do not choose a winner because one value looks nicer. If the code uses one of the values, you can say so here. The user decides which one is right. You cannot add notes after Step 6.

## Step 6: End your answer

End with exactly this block. Write nothing after it.

```
VERDICT: <CONSISTENT, LIKELY_CONSISTENT, CONCERNS, or INCONSISTENT>
CONFIDENCE: <high, medium, or low>
SUMMARY: <one sentence that says why>
SUGGESTIONS:
- <the places, and what to change or decide there, or NONE>
```

---

## Example

```
PAGES READ: 00-overview.md, 03-api.md, canonical-types.schema.json
PAGES NOT READ: NONE

THING: how long a session lasts
  PLACE 1: 00-overview.md:18, "A session ends after 30 minutes."
  PLACE 2: 03-api.md:41, "The session cookie is valid for 24 hours."
  CAN BOTH BE TRUE: NO, a cookie that is valid for 24 hours keeps the session open after 30 minutes
THING: Entry
  PLACE 1: 00-overview.md:9, "An Entry has id and body."
  PLACE 2: canonical-types.schema.json, Entry: id, body
  CAN BOTH BE TRUE: YES, the fields are the same
LINKS AND TYPES OK

NOTES: src/session.ts:4 uses 30 minutes.

VERDICT: INCONSISTENT
CONFIDENCE: high
SUMMARY: Two pages give a different length for a session.
SUGGESTIONS:
- 00-overview.md:18 and 03-api.md:41: decide on 30 minutes or 24 hours, then use that value on both pages.
```
