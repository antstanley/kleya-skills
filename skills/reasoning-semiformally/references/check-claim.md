# Form: check a claim

Use this when a scanner, a linter, a reviewer, or a person says the code has a problem, and you must say if that is true.

Do the steps in order. Write down each step before you start the next one.

**Remember:** a line can look dangerous and be safe, because earlier code stops the bad value. A line can also look safe from one caller and be open from another. Check every way in.

## Step 1: Say what the claim is

```
CLAIM: <one sentence. What problem does the report describe?>
LINE: <file>:<line>
  CODE: <copy the line>
BAD VALUE: <an exact value that would cause the problem on this line>
HARM: <what would go wrong>
```

If the report does not name a line, find the line where the harm would happen.

## Step 2: List every way in

Search the whole project for code that reaches LINE. If a function calls it, search for that function too. Keep going back until you reach the place where the value starts, such as a request, a file, a setting, or a fixed value in the code.

Write a numbered list with one line for each way in: `<number>. <file>:<line>, <where the value starts>`

- If you cannot search the project, write `COULD NOT SEARCH, UNKNOWN`.
- Only list ways in that are in this project. Do not count code that somebody might write later.
- If nothing in the project reaches LINE, write `NO WAY IN FOUND`. If the README or the package settings say that other projects use this code as a library, also write `OUTSIDE CALLERS, UNKNOWN`.

## Step 3: Send the bad value down each way

Do not stop when one way is safe. Look up every call on the way. Use [Name lookup](../SKILL.md#name-lookup) in `SKILL.md`. Write the LOOKUP block under the line that makes the call.

```
WAY <number>: <file>:<line> -> <file>:<line> -> LINE
  STARTS WITH: <exact value, chosen to get past the checks on this way>
  STEPS: <step with value> -> <step with value> -> <value on LINE>
  STOPPED BY: <file>:<line> and the code that stops it, or NOTHING, or UNKNOWN
  HARM HAPPENS: <YES, NO, or UNKNOWN>
```

- Write NO only if you can copy the code that stops the bad value, or if the value is fixed and can never be bad.
- A comment, a function name like `clean`, or a person saying "this is safe" is not proof. Read the code that does the work. If you cannot read it, write UNKNOWN.
- A check that runs after the harm does not stop it.

## Step 4: Get the verdict

Start at row 1. Stop at the first row that is true. That row is your verdict.

| Row | Is this true? | Verdict |
| --- | --- | --- |
| 1 | Any HARM HAPPENS is YES | REAL |
| 2 | You wrote UNKNOWN for any way in, or in Step 2 | UNKNOWN |
| 3 | None of the above | NOT REAL |

NOT REAL means "nothing in this project can cause it today". It does not mean the line is good code.

## Step 5: Write your notes

Write everything else you want to say here: a better way to write the line, what a new caller could break, what you did not run, and what would settle an UNKNOWN. You cannot add notes after Step 6.

## Step 6: End your answer

End with exactly these four lines. Write nothing after them. Your answer stops at SUMMARY.

```
VERDICT: <REAL, NOT REAL, or UNKNOWN>
ROW: <number>
PROOF: <the way in that causes the harm, or the code that stops it, or what you could not read>
SUMMARY: <one sentence that says why>
```

---

## Example

A linter says: "`menu.py` line 3 can divide by zero."

```
menu.py
1  def average(prices):
2      # the caller makes sure there are prices
3      return sum(prices) / len(prices)
4
5  def menu_footer(prices):
6      if not prices:
7          return "No items"
8      return f"Average: {average(prices)}"

report.py
1  from menu import average
2
3  def weekly(rows):
4      return average([row["price"] for row in rows if row["sold"]])
```

```
CLAIM: average() divides by zero.
LINE: menu.py:3
  CODE: return sum(prices) / len(prices)
BAD VALUE: prices = []
HARM: ZeroDivisionError

1. menu.py:8, the prices passed to menu_footer
2. report.py:4, the rows passed to weekly

WAY 1: menu.py:5 -> menu.py:8 -> LINE
  STARTS WITH: menu_footer([])
  STEPS: prices = [] -> not prices is True -> returns "No items" -> never reaches LINE
  STOPPED BY: menu.py:6, if not prices:
  HARM HAPPENS: NO
WAY 2: report.py:3 -> report.py:4 -> LINE
  STARTS WITH: weekly([{"price": 3, "sold": 0}])
  STEPS: sold is 0, so the row is left out -> prices = [] -> sum([]) / len([]) = 0 / 0 -> ZeroDivisionError
    LOOKUP: average on report.py:4
      RUNS: menu.py:1
      CODE: def average(prices):
      SHADOWED: NO
  STOPPED BY: NOTHING
  HARM HAPPENS: YES

NOTES: Return 0 from average() when the list is empty. That fixes every caller.

VERDICT: REAL
ROW: 1
PROOF: WAY 2. report.py:4 passes an empty list when nothing was sold.
SUMMARY: menu_footer checks for an empty list, but weekly does not, so a week without sales crashes.
```
