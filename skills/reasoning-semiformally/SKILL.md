---
name: reasoning-semiformally
description: Check code step by step by filling in a form before giving an answer. Use when reviewing a patch, diff or pull request, finding which line causes a bug, comparing two fixes, checking whether a change breaks other code, or working out which function a call really runs.
---

# Check code step by step

Do not guess the answer. Fill in a form. The form gives you the answer.

## Step 1: Should you use this?

Do NOT use this skill if one of these is true:

- The task is not about code.
- The change only touches comments, documentation, or spacing.

In all other cases, use it. Use it even if the answer looks obvious.

## Step 2: Pick one form

| Your task | Open this file |
| --- | --- |
| Someone gives you a change. You must say if it is good. | [references/check-patch.md](references/check-patch.md) |
| Something is broken. You must find the line that causes it. | [references/find-bug.md](references/find-bug.md) |
| Someone gives you two changes. You must say if they do the same thing. | [references/compare-patches.md](references/compare-patches.md) |

Open the file now. Do its steps in order.

If you must find a bug and also fix it, do this:

1. Fill in `find-bug.md`.
2. Write the fix.
3. Fill in `check-patch.md` for your fix.

## Step 3: Follow these rules

1. **Write every step down.** Copy the form. Replace each `<...>` with your answer. Do not leave a step out.
2. **Read the code before you write about it.** Open the file. Copy the exact line. Do not write code from memory.
3. **Use real values.** Write `total = 0`. Do not write "it processes the total".
4. **If you do not know, write UNKNOWN.** Then say what you could not find. UNKNOWN is a good answer. A guess is a bad answer.
5. **Run the code if you can do it safely.** Copy the real output into the form. Real output beats your own reasoning.
6. **Do not write the final answer first.** It goes at the end. If a step proves you wrong, change your answer.

## Name lookup

The forms tell you to "look up" a name. This means: find the exact code that runs. Two functions can have the same name, so the obvious one may be the wrong one.

**If the call has no dot before the name, like `foo()`**, answer all five questions. Do not stop early.

1. Is `foo` a parameter, a variable, or a function inside the current function, or inside a function around it?
2. Is `foo` a method of the current class? Only ask this for languages like Java, C#, C++, Kotlin, Swift and Ruby. For Python, JavaScript, TypeScript, Go, Rust and PHP, write NO.
3. Is `foo` defined or imported in this file, outside all functions and classes? If this happens more than once, use the last one that runs.
4. Does `foo` come from another file without being named here? Look for "import everything" lines such as `from x import *`. Look in other files of the same package or namespace.
5. Is `foo` built into the language?

The first YES is the code that runs. If there is a second YES, also write SHADOWED.

**If the call has something before the name, like `x.foo()` or `x::foo()`**, answer these questions.

1. What is `x`? Find the line that gives `x` its value. Copy it.
2. Is `foo` defined in `x`, or in the class of `x`? If YES, that is the code that runs.
3. If not, is `foo` defined in a parent class or an interface of `x`? Check the nearest parent first.

Write the result like this:

```
LOOKUP: <name> on <file>:<line>
  RUNS: <file>:<line>, or "built in", or UNKNOWN
  CODE: <copy the line that defines it>
  SHADOWED: <NO, or the other place with the same name>
```
