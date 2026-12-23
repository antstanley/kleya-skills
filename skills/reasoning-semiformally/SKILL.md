---
name: reasoning-semiformally
description: Find the cause of a bug, or check whether a code change is correct, by filling in a step-by-step form before answering. Load it before answering any question like why does this crash, why is this result wrong, where is the bug, is this patch safe, which fix is better, will this change break other code, or which function does this call run, even when the answer looks obvious. Also use it to review a patch, diff or pull request. Not for reviewing specs or change specs, or checking code against written guidelines (use spec-reviewer).
---

# Check code step by step

Do not guess the answer. Fill in a form. The form gives you the answer.

## Step 1: Should you use this?

Do NOT use this skill if one of these is true:

- The task is not about code.
- The change only touches comments, documentation, or spacing that cannot change what the code does. In Python, indentation can.
- No row in the Step 2 table fits your task.

In all other cases, use it. Use it even if the answer looks obvious.

## Step 2: Pick one form

| Your task | Open this file |
| --- | --- |
| Someone gives you a change. You must say if it is good. | [references/check-patch.md](references/check-patch.md) |
| Something is broken. You must find the line that causes it. | [references/find-bug.md](references/find-bug.md) |
| Someone gives you two changes. You must say if they do the same thing. | [references/compare-patches.md](references/compare-patches.md) |
| Someone asks which function a call really runs. | No file. Do [Name lookup](#name-lookup) below. Your answer is the LOOKUP block. |

Open the file now. Then read Step 3 below. Then do the steps in the file, in order.

If you must find a bug and also fix it, do this:

1. Fill in `find-bug.md`.
2. Write the fix.
3. Fill in `check-patch.md` for your fix.

If you must say which of two changes is better, do this:

1. Fill in `compare-patches.md`.
2. Fill in `check-patch.md` for each change.
3. Write which change is better, and why.

Each form ends with "Write nothing after them". If you still have steps left in one of these lists, keep going anyway.

## Step 3: Follow these rules

1. **Write every step down.** Copy the form into your answer. Replace each `<...>` with your answer. Do not leave a step out.
2. **Read the code before you write about it.** Open the file. Copy the exact line. Do not write code from memory.
3. **Use real values.** Write `total = 0`. Do not write "it processes the total".
4. **If you do not know, write UNKNOWN.** Then say what you could not find. UNKNOWN is a good answer. A guess is a bad answer.
5. **Run the code if you can do it safely.** Copy the real output into the form. Real output beats your own reasoning.
6. **Do not write the final answer first.** It goes at the end. If a step proves you wrong, change your answer.

## Name lookup

The forms tell you to "look up" a name. This means: find the exact code that runs. Two functions can have the same name, so the obvious one may be the wrong one.

**If the call has no dot before the name, like `foo()`**, answer all five questions. Do not stop early.

1. Is `foo` a parameter, a variable, or a function inside the current function, or inside a function around it? In Java and Ruby, variables do not count.
2. Is `foo` a method of the current class, or of its parent class? Only ask this for languages like Java, C#, C++, Kotlin, Swift and Ruby. For Python, JavaScript, TypeScript, Go, Rust and PHP, write NO.
3. Is `foo` defined or imported in this file, outside all functions and classes? If this happens more than once, use the last one that runs. In Python, `from x import *` counts here if `x` has a `foo`.
4. Does `foo` come from another file without being named here? Look for "import everything" lines such as `import x.*`. Look in other files of the same package or namespace.
5. Is `foo` built into the language?

The first YES is the code that runs. If there is a second YES, write that place in SHADOWED.

**If the call has something before the name, like `x.foo()` or `x::foo()`**, answer these questions.

1. What is `x`? Find the line that sets, defines, or imports `x`. Copy it. If `x` is an object, use the class it was created with, not the type it is declared as. In C++ and C#, this is only true if `foo` is virtual, abstract, or from an interface.
2. Is `foo` defined in `x`, or in the class of `x`? If YES, that is the code that runs.
3. If not, is `foo` defined in a parent class or an interface of `x`? Check the nearest parent first.

In Java, C#, C++, Kotlin and Swift, one place can have several functions called `foo` that take different arguments. Pick the one that fits the arguments in the call.

Write the result like this:

```
LOOKUP: <name> on <file>:<line>
  RUNS: <file>:<line>, or "built in", or UNKNOWN
  CODE: <copy the line that defines it. If it is built in, say how you know>
  SHADOWED: <NO, or the other place with the same name>
```
