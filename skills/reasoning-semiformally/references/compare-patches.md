# Form: compare two patches

Do the steps in order. Write down each step before you start the next one.

**Remember:** two patches can look different and do the same thing. Two patches can look alike and do different things. Only the results matter.

## Step 1: Say what each patch changes

Write one PATCH block for each function, class, or constant that a patch changes.

```
GOAL: <one sentence. What should both patches do?>

PATCH 1: <file>, <name>, line <number>
  NEW: <copy the new lines, or "nothing" if the code is deleted>
PATCH 2: <file>, <name>, line <number>
  NEW: <copy the new lines, or "nothing" if the code is deleted>
```

## Step 2: Look up every call on the NEW lines

Use [Name lookup](../SKILL.md#name-lookup) in `SKILL.md`. Write one LOOKUP block for each call in each patch.

If there are no calls, write `NO CALLS`.

## Step 3: List the checks

Write a numbered list. Include all of these:

1. Every test that runs the changed code. If there are no tests, write `NO TESTS FOUND`.
2. One input that shows the problem the patches fix.
3. One call from each place in the project that uses a function changed by Patch 1.
4. One call from each place in the project that uses a function changed by Patch 2.
5. One odd input that this program could really get, such as empty, zero, or missing. Do not invent an input that nobody would send.

For 3 and 4:

- If there are more than 5 places, check at least 5. If you do not check them all, write `NOT CHECKED: <number> places, UNKNOWN`.
- If you find no places, write `NO USERS FOUND`.
- If you cannot search the project, write `COULD NOT SEARCH, UNKNOWN`.

Your list can have more than 5 numbers. If two checks use the same input, write "the same as check <number>" and do it only once.

## Step 4: Do each check on both patches

Follow the input through the code. Write the value after each step.

```
CHECK <number>: <exact input or test name>
  PATCH 1: <step with value> -> <result>
  PATCH 2: <step with value> -> <result>
  COMPARE: <SAME, DIFFERENT, or UNKNOWN>
```

Two errors of the same kind are SAME. An error and a value are DIFFERENT.

## Step 5: Get the verdict

Start at row 1. Stop at the first row that is true. That row is your verdict.

| Row | Is this true? | Verdict |
| --- | --- | --- |
| 1 | Any COMPARE is DIFFERENT | NOT_EQUIVALENT |
| 2 | You wrote UNKNOWN anywhere | UNKNOWN |
| 3 | Every COMPARE is SAME | EQUIVALENT |

EQUIVALENT means "the same on every check I did". It does not prove they are always the same.

## Step 6: Write your notes

Write everything else you want to say here: advice, a suggested fix, and what you did not run or could not see. You cannot add notes after Step 7.

## Step 7: End your answer

End with exactly these three lines. Write nothing after them. Your answer stops at SUMMARY.

```
VERDICT: <EQUIVALENT, NOT_EQUIVALENT, or UNKNOWN>
PROOF: <the CHECK number that was DIFFERENT, or "all checks SAME", or what is UNKNOWN>
SUMMARY: <one sentence that says why>
```

---

## Example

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

```
GOAL: price_label(3.5) returns "$3.50" and does not crash.

PATCH 1: text.py, price_label, line 7
  NEW: return "$" + builtins.format(amount, ".2f")
PATCH 2: text.py, format, line 4
  NEW: return builtins.format(value, width)

LOOKUP: builtins.format on text.py:7 (Patch 1)
  RUNS: built in
  CODE: import builtins (text.py:1), so this is Python's own format
  SHADOWED: NO
LOOKUP: builtins.format on text.py:4 (Patch 2)
  RUNS: built in
  CODE: import builtins (text.py:1), so this is Python's own format
  SHADOWED: NO

CHECKS:
1. NO TESTS FOUND
2. price_label(3.5)
3. menu.py:4 uses price_label (Patch 1): price_label(3.5), the same as check 2
4. text.py:7 uses format (Patch 2): price_label(3.5), the same as check 2
5. menu.py:4 uses format (Patch 2): format("Tea", 10)
6. price_label(0)

CHECK 2: price_label(3.5)
  PATCH 1: built-in format(3.5, ".2f") = "3.50" -> "$3.50"
  PATCH 2: format on text.py:3 runs -> built-in format(3.5, ".2f") = "3.50" -> "$3.50"
  COMPARE: SAME
CHECK 5: format("Tea", 10)
  PATCH 1: "Tea".rjust(10) -> "       Tea"
  PATCH 2: built-in format("Tea", 10) -> TypeError
  COMPARE: DIFFERENT
CHECK 6: price_label(0)
  PATCH 1: built-in format(0, ".2f") = "0.00" -> "$0.00"
  PATCH 2: format on text.py:3 runs -> built-in format(0, ".2f") = "0.00" -> "$0.00"
  COMPARE: SAME

VERDICT: NOT_EQUIVALENT
PROOF: CHECK 5
SUMMARY: Both patches fix prices, but Patch 2 makes menu.py:4 crash.
```
