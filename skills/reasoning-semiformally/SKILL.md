---
name: reasoning-semiformally
description: Find the cause of a bug, check whether a code change is correct, or check whether a reported problem in the code is real, by filling in a step-by-step form before answering. Load it before answering any question like why does this crash, why is this result wrong, where is the bug, is this patch safe, which fix is better, is this scanner, linter or review finding real or a false alarm, does this fix close the hole, will this change break other code, or which function does this call run, even when the answer looks obvious. Also use it to review a patch, diff or pull request. Not for scanning a whole project for problems, reviewing specs or change specs, or checking code against written guidelines (use spec-reviewer).
---

# Check code with a form

Do not guess the answer. Fill in a form with facts from the code: the lines that run, the values they give, and the results of tests. The facts give you the answer. The form is part of the report that the user gets, so they can check each fact in the code.

## Step 1: Should you use this?

Do NOT use this skill if one of these is true:

- The task is not about code.
- The change only touches comments, documentation, or spacing that cannot change what the code does. In Python, indentation can.
- No row in the Step 4 table fits your task.

In all other cases, use it. Use it even if the answer looks obvious.

## Step 2: Find what to check

If the user named a file, a patch, a line, or a pull request, use that. Go to Step 3.

People often just say "review this PR" or "check this". Then look in this order, and stop at the first one that you find:

1. **A pull request:** the open pull request for the current branch. If you cannot look that up, use all commits on this branch that are not on the main branch.
2. **Changes that are not committed.**
3. **Nothing.** Do not fill in a form, do not give a verdict, and do not review old commits or the whole project instead. Say where you looked, and ask the user what to check. Stop here.

If the user says that something is wrong but not where, search the project for the words they used. Then look at the latest commits that touched that code.

If the user did not say what the change is for, take the GOAL from the pull request text, the commit messages, or the comments near the code. Say in your notes where you got it. Do not ask for things that you can find yourself.

## Step 3: Who should do the check?

An agent that wrote the code, or already talked about it, misses mistakes. A new agent finds them.

Do the check yourself, and go to Step 4, if one of these is true:

- Another agent asked you to do this check. You are the new agent. Do not start another one.
- Nobody worked on this code or gave an opinion about it earlier in this conversation. You are already a fresh reader.
- You only need [Name lookup](#name-lookup).
- You cannot start another agent. Then open every file again, and check each fact in the code.

In all other cases, start one new agent with a fresh start. Give it this task:

```
Use the reasoning-semiformally skill. You are the new agent, so do the check yourself.
QUESTION: <what the user asked, in the user's words>
LOOK AT: <the files, patch, or commits to check, and nothing outside them that the user ruled out>
GOAL: <what the code should do, if the user said so>
FIX: <YES if the user asked for a fix, or NO>
```

Leave out opinions, how the change works, what was tried, and where the problem might be. The new agent must find that in the code.

Wait until it is done. Do not check or fix the code again yourself. Tell the user what it found and what it changed, and end with its closing lines, unchanged. If the user asks for a fix later, send that to the same agent if you can.

## Step 4: Pick one form

| Your task | Open this file |
| --- | --- |
| Someone gives you a change. You must say if it is good. | [references/check-patch.md](references/check-patch.md) |
| A scanner, a linter, a reviewer, or a person says the code could go wrong, but nobody has seen it happen. You must say if that is true. | [references/check-claim.md](references/check-claim.md) |
| Something goes wrong when the code runs. You must find the line that causes it. | [references/find-bug.md](references/find-bug.md) |
| Someone gives you two changes. You must say if they do the same thing. | [references/compare-patches.md](references/compare-patches.md) |
| Someone asks which function a call really runs. | No file. Do [Name lookup](#name-lookup) below. Your answer is the LOOKUP block. |

Open the file now. Then read Step 5 below. Then do the steps in the file, in order.

If you must say which of two changes is better, do this:

1. Fill in `compare-patches.md`.
2. Fill in `check-patch.md` for each change.
3. Write which change is better, and why.

Each form ends with "Write nothing after them". If you still have steps left in this list or in Step 6, keep going anyway.

## Step 5: Follow these rules

1. **Fill in every block.** Copy the form into your report. Replace each `<...>` with a fact from the code. An empty block means that something was not checked.
2. **Read the code before you write about it.** Open the file. Copy the exact line. Do not write code from memory.
3. **Use real values.** Write `total = 0`. Do not write "it processes the total".
4. **If you do not know, write UNKNOWN.** Then say what you could not find. UNKNOWN is a good answer. A guess is a bad answer.
5. **Run the code if you can do it safely.** Copy the real output into the form. Real output is better proof than reading the code.
6. **Put the result at the end.** It comes from the blocks above it. If a block does not agree with the result, the block is right.

## Step 6: Make the fix, if the user wants one

Do this only if the user asked for a fix, or if FIX is YES. In all other cases, do not change any file. Write the fix in your notes and offer to make it.

The agent that filled in the form makes the fix. It has already read the code, so do not hand the fix to another agent.

When the user asks for a fix, the two commits below are part of the job. You do not need to ask about them.

1. **Commit what is there now.** If the code you checked has changes that are not committed, commit them before you touch them. Then the fix is easy to see and easy to undo.
2. **Write the fix.** Change only what the form showed is wrong.
3. **Check the fix.** Fill in `check-patch.md` for it. If the verdict is BUGGY, change the fix and check it again. If it is still BUGGY after two tries, stop and tell the user.
4. **Commit the fix on its own.** Say in the message what was wrong. Do this before you write your final answer.

Rules for both commits:

- Use the version control tool and the message style that the project already uses.
- Commit only the files that belong to this work. Add them by name. Leave other changed files alone, and tell the user about them.
- Do not push.
- If one command is refused, still try the commits. They are separate commands.
- Do not commit if the user or the project says not to, or if there is no version control. Still do 2 and 3, and tell the user that the fix is not committed.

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
