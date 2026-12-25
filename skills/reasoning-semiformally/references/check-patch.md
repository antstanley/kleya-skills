# Form: check a patch

Do the steps in order. Write down each step before you start the next one.

## Step 1: Say what changed

Write one CHANGED block for each function, class, or constant the patch changes.

```
GOAL: <one sentence. What should be better after this patch? Use the words of the person who asked. Do not make the goal smaller to fit the patch>

CHANGED: <file>, <name>, line <number>
  OLD: <copy the old lines, or "nothing" if the code is new>
  NEW: <copy the new lines, or "nothing" if the code is deleted>
```

In the steps below, if you call a function that did not exist before the patch, write "nothing" for OLD CODE or OLD RESULT.

## Step 2: Look up every call on the NEW lines

Use [Name lookup](../SKILL.md#name-lookup) in `SKILL.md`. Write one LOOKUP block for each call.

If there are no calls, write `NO CALLS`.

## Step 3: Test the goal

Pick one real input that shows the problem. If the patch does not fix a problem, pick a normal input.

Follow the input through the code. Write the value after each step.

```
INPUT: <exact input>
EXPECTED: <the correct result>
OLD CODE: <step with value> -> <step with value> -> <result>
NEW CODE: <step with value> -> <step with value> -> <result>
GOAL MET: <YES, NO, or UNKNOWN>
```

Write YES only if the NEW CODE result is the same as EXPECTED.

## Step 4: Test the code that uses it

Search the whole project for each name in your CHANGED blocks. Write one block for each place that uses it. Do not count import lines or the lines the patch changes.

```
USED BY: <file>:<line>
  CODE: <copy the line>
  OLD RESULT: <exact value>
  NEW RESULT: <exact value>
  BROKEN: <YES, NO, or UNKNOWN>
```

- Write BROKEN: YES if the old result was correct and the new result is wrong. A result that the GOAL says must change is not broken. If both results are wrong, write NO, and say so in your notes.
- If there are more than 5 places, check at least 5. If you do not check them all, write `NOT CHECKED: <number> places, UNKNOWN`.
- If you find no places, write `NO USERS FOUND`.
- If you cannot search the project, write `COULD NOT SEARCH, UNKNOWN`.

## Step 5: Look for the same problem in other places

If the patch does not fix a problem, write `NOT A FIX` and go to Step 6.

A patch can fix one place and miss another. Search the project for other code that does the same thing as the old code: the same call, the same data, or the same missing check. Look first at the functions next to the changed one. Write one block for each place that the patch does not change.

```
ALSO LOOK AT: <file>:<line>
  CODE: <copy the line>
  INPUT: <exact input that would show the same problem here>
  RESULT: <exact value after the patch>
  STILL OPEN: <YES, NO, or UNKNOWN>
```

- Write YES only if the same problem really happens here. Code that only looks similar is NO.
- If you find no such places, write `NO OTHER PLACES FOUND`.
- If you cannot search the project, write `COULD NOT SEARCH, UNKNOWN`.

## Step 6: Test odd inputs

Pick 3 inputs that this program could really get. Ideas: empty, zero, negative, missing, very big. Do not invent an input that nobody would send, such as a price of 1.005. If the patch is meant to block bad input, at least one of your 3 must be a different bad input that tries to get past it.

```
ODD INPUT: <exact input>
  OLD RESULT: <exact value or error>
  NEW RESULT: <exact value or error>
  RATING: <OK, WORSE, STILL BAD, or UNKNOWN>
```

- OK: the new result is correct.
- WORSE: the old result was correct and the new result is wrong.
- STILL BAD: the new result is wrong, and the old result was wrong too, or there was no old result.

## Step 7: Get the verdict

Start at row 1. Stop at the first row that is true. That row is your verdict.

| Row | Is this true? | Verdict |
| --- | --- | --- |
| 1 | GOAL MET is NO | BUGGY |
| 2 | Any BROKEN is YES | BUGGY |
| 3 | Any RATING is WORSE | BUGGY |
| 4 | GOAL MET is UNKNOWN | CONCERNS |
| 5 | Any RATING is STILL BAD, or any STILL OPEN is YES | CONCERNS |
| 6 | You wrote UNKNOWN anywhere | LIKELY_CORRECT |
| 7 | None of the above | CORRECT |

For CONFIDENCE, look at how often you wrote UNKNOWN. Never is `high`. Once is `medium`. More than once is `low`.

## Step 8: Write your notes

Write everything else you want to say here: advice, a suggested fix, and what you did not run or could not see. You cannot add notes after Step 9.

## Step 9: End your answer

End with exactly these four lines. Write nothing after them. Your answer stops at SUMMARY.

```
VERDICT: <CORRECT, LIKELY_CORRECT, CONCERNS, or BUGGY>
ROW: <number>
CONFIDENCE: <high, medium, or low>
SUMMARY: <one sentence that says why>
```

---

## Examples

Both examples use this code. The bug: `price_label(3.5)` crashes. It should return `"$3.50"`.

```
text.py
1  import builtins
2
3  def format(value, width):
4      return str(value).rjust(width)
5
6  def price_label(amount):
7      return "$" + format(amount, ".2f")

menu.py
1  from text import format, price_label
2
3  def menu_row(name, amount):
4      return format(name, 10) + price_label(amount)
```

### Example 1: a good patch

The patch changes line 7 of `text.py`.

```
GOAL: price_label(3.5) returns "$3.50" and does not crash.

CHANGED: text.py, price_label, line 7
  OLD: return "$" + format(amount, ".2f")
  NEW: return "$" + builtins.format(amount, ".2f")

LOOKUP: builtins.format on text.py:7
  RUNS: built in
  CODE: import builtins (text.py:1), so this is Python's own format
  SHADOWED: NO

INPUT: price_label(3.5)
EXPECTED: "$3.50"
OLD CODE: amount = 3.5 -> format on text.py:3 runs with width = ".2f" -> "3.5".rjust(".2f") -> TypeError
NEW CODE: amount = 3.5 -> built-in format(3.5, ".2f") = "3.50" -> "$" + "3.50" -> "$3.50"
GOAL MET: YES

USED BY: menu.py:4
  CODE: return format(name, 10) + price_label(amount)
  OLD RESULT: menu_row("Tea", 3.5) = TypeError
  NEW RESULT: menu_row("Tea", 3.5) = "       Tea$3.50"
  BROKEN: NO

NO OTHER PLACES FOUND

ODD INPUT: price_label(0)
  OLD RESULT: TypeError
  NEW RESULT: "$0.00"
  RATING: OK
ODD INPUT: price_label(-2)
  OLD RESULT: TypeError
  NEW RESULT: "$-2.00"
  RATING: OK
ODD INPUT: price_label(1000000)
  OLD RESULT: TypeError
  NEW RESULT: "$1000000.00"
  RATING: OK

VERDICT: CORRECT
ROW: 7
CONFIDENCE: high
SUMMARY: The patch calls Python's own format, so prices work and the only user still works.
```

### Example 2: a bad patch

The patch changes line 4 of `text.py`. It fixes the bug but breaks something else. Step 4 finds the problem.

```
GOAL: price_label(3.5) returns "$3.50" and does not crash.

CHANGED: text.py, format, line 4
  OLD: return str(value).rjust(width)
  NEW: return builtins.format(value, width)

LOOKUP: builtins.format on text.py:4
  RUNS: built in
  CODE: import builtins (text.py:1), so this is Python's own format
  SHADOWED: NO

INPUT: price_label(3.5)
EXPECTED: "$3.50"
OLD CODE: amount = 3.5 -> format on text.py:3 runs with width = ".2f" -> "3.5".rjust(".2f") -> TypeError
NEW CODE: amount = 3.5 -> format on text.py:3 runs with width = ".2f" -> built-in format(3.5, ".2f") = "3.50" -> "$3.50"
GOAL MET: YES

USED BY: text.py:7
  CODE: return "$" + format(amount, ".2f")
  OLD RESULT: price_label(3.5) = TypeError
  NEW RESULT: price_label(3.5) = "$3.50"
  BROKEN: NO
USED BY: menu.py:4
  CODE: return format(name, 10) + price_label(amount)
  OLD RESULT: format("Tea", 10) = "       Tea"
  NEW RESULT: format("Tea", 10) = TypeError, because built-in format needs text, not the number 10
  BROKEN: YES

NO OTHER PLACES FOUND

ODD INPUT: format("", 10)
  OLD RESULT: "          "
  NEW RESULT: TypeError
  RATING: WORSE
ODD INPUT: price_label(0)
  OLD RESULT: TypeError
  NEW RESULT: "$0.00"
  RATING: OK
ODD INPUT: price_label(-2)
  OLD RESULT: TypeError
  NEW RESULT: "$-2.00"
  RATING: OK

VERDICT: BUGGY
ROW: 2
CONFIDENCE: high
SUMMARY: Prices work now, but menu.py:4 passes the number 10 to format and crashes.
```
