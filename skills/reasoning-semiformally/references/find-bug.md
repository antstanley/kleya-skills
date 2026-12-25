# Form: find a bug

Do the steps in order. Write down each step before you start the next one.

**Remember:** the line that crashes is often NOT the line that is wrong. An earlier line may have passed it a bad value.

## Step 1: Say what is wrong

```
INPUT: <exact input that shows the bug>
SYMPTOM: <what happens now>
EXPECTED: <what should happen>
```

If nobody gave you an input, make one that shows the bug.

## Step 2: Follow the input

Start where the input enters the code. Write one line for each line of code that runs. Stop when you reach the symptom.

When you reach a call, look it up. Use [Name lookup](../SKILL.md#name-lookup) in `SKILL.md`. Write the LOOKUP block under the line that makes the call.

```
<file>:<line>  <copy the code>
  VALUE: <exact value after this line runs>
  OK: <YES, NO, or UNKNOWN>
```

Write NO if the value, or the values passed to a call, are not what they should be.

## Step 3: Test each suspect

These lines are suspects:

- Every line marked NO.
- Every line that called a function containing a NO line.

If the problem is a missing line, the suspect is the line just before the gap.

Write one block for each suspect. If the bug needs two or more lines changed together, put them all in one block and test them as one change.

```
SUSPECT: <file>:<line>
  CHANGE: <write the fixed line>
  Q1. If I change ONLY this line, is the symptom gone? <YES, NO, or UNKNOWN, because ...>
  Q2. Does all other code that uses this line still work? <YES, NO, or UNKNOWN, because ...>
  RESULT: <ROOT CAUSE, NOT THE CAUSE, or UNKNOWN>
```

To answer Q2, search the project for other code that uses this function.

For RESULT:

- ROOT CAUSE: Q1 is YES and Q2 is YES.
- NOT THE CAUSE: Q1 is NO or Q2 is NO.
- UNKNOWN: anything else.

## Step 4: Give the answer

- **One ROOT CAUSE:** that is your answer. If its block has two or more lines, list all of them.
- **More than one ROOT CAUSE:** pick the one that runs first. Put the others in ALSO POSSIBLE.
- **No ROOT CAUSE:** go back to Step 2. Start from an earlier line and try once more. If you still find nothing, write `ROOT CAUSE: UNKNOWN` and `FIX: UNKNOWN`. In REASON, say what you could not find.
- **Any suspect with RESULT: UNKNOWN:** put it in ALSO POSSIBLE.

## Step 5: Write your notes

Write everything else you want to say here: advice, a suggested fix, and what you did not run or could not see. You cannot add notes after Step 6.

## Step 6: End your answer

End with exactly these four lines. Write nothing after them. Your answer stops at ALSO POSSIBLE.

```
ROOT CAUSE: <file>:<line>, or UNKNOWN
REASON: <one sentence that says why this line is wrong, or what you could not find>
FIX: <the fixed line, or UNKNOWN>
ALSO POSSIBLE: <other lines, or NONE>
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

The program crashes on line 4 of `text.py`. But line 4 is not the cause.

```
INPUT: price_label(3.5)
SYMPTOM: TypeError on text.py:4
EXPECTED: "$3.50"

text.py:7  return "$" + format(amount, ".2f")
  LOOKUP: format on text.py:7
    RUNS: text.py:3
    CODE: def format(value, width):
    SHADOWED: Python also has a built-in format
  VALUE: calls format with value = 3.5, width = ".2f"
  OK: NO, because width should be a number and ".2f" is text
text.py:4  return str(value).rjust(width)
  LOOKUP: str on text.py:4
    RUNS: built in
    CODE: text.py does not define or import str, so this is Python's own str
    SHADOWED: NO
  LOOKUP: rjust on text.py:4
    RUNS: built in
    CODE: str(value) makes a str, and rjust is a method of Python's own str
    SHADOWED: NO
  VALUE: "3.5".rjust(".2f") = TypeError
  OK: NO

SUSPECT: text.py:7
  CHANGE: return "$" + builtins.format(amount, ".2f")
  Q1. If I change ONLY this line, is the symptom gone? YES, because built-in format(3.5, ".2f") = "3.50"
  Q2. Does all other code that uses this line still work? YES, because menu.py:4 still gets text from price_label
  RESULT: ROOT CAUSE
SUSPECT: text.py:4
  CHANGE: return builtins.format(value, width)
  Q1. If I change ONLY this line, is the symptom gone? YES, because built-in format(3.5, ".2f") = "3.50"
  Q2. Does all other code that uses this line still work? NO, because menu.py:4 calls format(name, 10), and built-in format("Tea", 10) = TypeError
  RESULT: NOT THE CAUSE

ROOT CAUSE: text.py:7
REASON: It means to call Python's own format, but the format on text.py:3 has the same name and runs instead.
FIX: return "$" + builtins.format(amount, ".2f")
ALSO POSSIBLE: NONE
```
