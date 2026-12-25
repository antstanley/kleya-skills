# Form R2: does the code match the spec pages?

Use this to compare spec pages with the code, in both directions: is everything on the page in the code, and is everything important in the code on a page?

Do the steps in order. Write down each step before you start the next one.

**Is it a guidelines page, or is the question about how something looks or feels?** Then read [guidelines.md](guidelines.md) now. It changes some of the steps.

**Stop first if nothing is built.** If the pages say that no code exists yet, or are all `Draft`, and you find no code either, do not give a verdict. Say "not built yet" and stop.

**If only a part is built,** and the spec says that no code exists yet, fill in the form. The missing parts are work to do. The fix is to build them, and to correct the sentence that says no code exists.

## Step 1: Say what you compare

```
PAGES: <the spec pages and schema files you check>
CODE: <the folders and files they describe>
CODE NOT SEEN: <project code that these pages or files point to but that you cannot open, or NONE>
CLAIMS: <number of claims you will check>
```

A claim is one thing that you can check: a name, a field, a route, a limit, a rule, or a sentence that says what the code does. Take them from the text and from the schema. If the user asked about one rule only, check only the claims for that rule.

If the page does not say which code it describes and there is more than one candidate, say so. Tell the user which one you chose, or ask.

## Step 2: Check each claim

Look for the code in the place that the page names. Then search the rest of the project. Then look in the packages that the code uses. Write one block for each claim:

```
CLAIM <number>: <copy the words from the page>
  CODE: <file>:<line> and the copied line, or NOT FOUND
  TEST: <an exact input -> the exact result that this code gives. For a name or a type, list its fields>
  RESULT: <MATCHES, MISMATCH, MISSING, OUTSIDE, or UNVERIFIED>
```

| RESULT | Use it when |
| --- | --- |
| MATCHES | The code does what the page says |
| MISMATCH | The code exists, but a name, field, type, value, or behavior is different |
| MISSING | You searched, and the project does not have it |
| OUTSIDE | The claim is about another system, such as "the host application starts it". No code in this project can prove it. This does not change the verdict |
| UNVERIFIED | The code is here, but reading it does not settle the claim, for example because it depends on a setting that you cannot see |

- **The same name is not proof.** Compare every field, also the ones that come from another type. For behavior, do the TEST with real values.
- **Test the edges.** For a limit, use a value exactly on the limit and one above it. For an order, use two items. For a rule about "every" or "never", look for one case that breaks it.
- **Look at the callers.** If code exists but nothing uses it, the behavior is not there. Write MISMATCH.
- If CODE NOT SEEN is the only reason why you cannot find something, write that in CODE and use `NOT SEEN` as the result.

## Step 3: Check the other direction

List what the code offers to the outside: entities, routes, exported functions, stored fields, and named limits. Do not list helpers, or details of something that a page already describes. If a name points to code that you cannot open, write NOT SEEN, not UNSPEC'D.

`<file>:<line>, <name>: <page -> heading that describes it, or UNSPEC'D>`

## Step 4: Decide the fix for each problem

Read the change specs in `.specs/changes/` first. If one of them already describes a difference, the fix is to merge that change spec, after R3 and R1. Do not suggest a separate edit.

Write one block for each MISMATCH, MISSING, and UNSPEC'D:

```
PROBLEM: <the claim or the name>
  TYPE: <INCORRECT, MISSING, or UNSPEC'D>
  WHICH IS RIGHT: <CODE, SPEC, or ASK THE USER, and what shows that>
  FIX: <where, and what to change there>
```

| What is wrong | The fix |
| --- | --- |
| The code is right, and the page is old or silent | Change the page |
| The page is right, and the code is wrong | Change the code. Do not change the page |
| The code does not exist, and the spec says that the project is not finished yet | Build it |
| The code does not exist in any other case | Build it, if the page is right. Or take the claim off the page, and put it in Open questions or in a change spec |
| Nobody can tell | Ask the user |

"Deferred" explains why the code is missing. It does not make the page true. The fix must still take the claim off the page.

## Step 5: Get the verdict

Start at row 1. Stop at the first row that is true. That row is your verdict.

| Row | Did you write any of these? | Verdict |
| --- | --- | --- |
| 1 | MISMATCH or MISSING | DIVERGES |
| 2 | UNVERIFIED, UNSPEC'D, or POLICY CONFLICT | CONCERNS |
| 3 | NOT SEEN, or anything in CODE NOT SEEN | LIKELY_CONFORMS |
| 4 | None of the above | CONFORMS |

CONFIDENCE is `high` if you opened the code for every claim. It is `medium` if you did not list everything in Step 3. In all other cases it is `low`.

## Step 6: Write your notes

Write everything else here: OUTSIDE claims, what you did not run, and what a problem means for a change spec that is not merged yet. You cannot add notes after Step 7.

## Step 7: End your answer

End with exactly this block. Write nothing after it. Write one DIVERGENCES line for each problem, and one for each UNVERIFIED or POLICY CONFLICT that says what would settle it.

```
VERDICT: <CONFORMS, LIKELY_CONFORMS, CONCERNS, or DIVERGES>
CONFIDENCE: <high, medium, or low>
SUMMARY: <one sentence that says why>
DIVERGENCES:
- <TYPE>: <the claim or name, and where it is> -> <the fix, or NONE>
```

---

## Example

`01-domain-model.md` says: "An `Entry` has `id`, `body`, and `updatedAt`." "A `Tag` has `id` and `name`." "`GET /entries` returns the newest entry first."

```
PAGES: .specs/editor/specs/01-domain-model.md
CODE: src/domain/, src/routes.ts
CODE NOT SEEN: NONE
CLAIMS: 3

CLAIM 1: "An Entry has id, body, and updatedAt."
  CODE: src/domain/entry.ts:8, type Entry = { id: string; body: string }
  TEST: page: id, body, updatedAt. Code: id, body
  RESULT: MISMATCH
CLAIM 2: "A Tag has id and name."
  CODE: NOT FOUND. Searched src/ for Tag and tag
  TEST: none
  RESULT: MISSING
CLAIM 3: "GET /entries returns the newest entry first."
  CODE: src/routes.ts:14, entries.sort((a, b) => b.createdAt - a.createdAt)
  TEST: createdAt 1 and 2 -> 2 comes first
  RESULT: MATCHES

src/domain/entry.ts:8, Entry: 01-domain-model.md -> Entities
src/domain/draft.ts:6, Draft: UNSPEC'D
src/routes.ts:14, GET /entries: 01-domain-model.md -> Routes

PROBLEM: Entry.updatedAt
  TYPE: INCORRECT
  WHICH IS RIGHT: ASK THE USER. Nothing shows if the field was removed or never built
  FIX: take updatedAt off the page, or add it to src/domain/entry.ts
PROBLEM: Tag
  TYPE: MISSING
  WHICH IS RIGHT: ASK THE USER. An open question says that tags come later
  FIX: take Tag off the page and put it in Open questions, or build it
PROBLEM: Draft
  TYPE: UNSPEC'D
  WHICH IS RIGHT: CODE. src/routes.ts uses it
  FIX: describe Draft under Entities

NOTES: I read the code and did not run it.

VERDICT: DIVERGES
CONFIDENCE: high
SUMMARY: The page names a field and an entity that the code does not have, and it leaves out Draft.
DIVERGENCES:
- INCORRECT: Entry.updatedAt, 01-domain-model.md -> Entities -> decide if the field should exist, then change the page or the code.
- MISSING: Tag, 01-domain-model.md -> Entities -> move it to Open questions, or build it.
- UNSPEC'D: Draft, src/domain/draft.ts:6 -> describe it under Entities.
```
