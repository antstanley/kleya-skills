---
name: spec-reviewer
description: Check the specs, change specs (RFCs) and written guidelines in a repo's .specs/ directory by filling in a step-by-step form before answering. Load it before answering any question like does the code match the spec, do our specs contradict each other, is this change spec or RFC done, how much of it is implemented, can we accept or merge it, has the UI drifted from our design guidelines, or does this code follow our coding guidelines, even when the answer looks obvious or a note says it was already reviewed. Also use it to review a spec, or a pull request against the spec, and to fix what that review finds. Not for writing specs or carrying out a merge (use spec-creator) or judging whether a patch works (use reasoning-semiformally).
---

# Check specs step by step

Do not guess the answer. Fill in a form. The form gives you the verdict.

Words used here:

- **Spec page:** a page in `.specs/` that says what exists now. If nothing is built yet, it says what will be built.
- **Change spec:** one file in `.specs/changes/` that proposes a change to spec pages. Some people call it an RFC.
- **Guidelines page:** a spec page with rules for code or design.

## Step 1: Should you use this?

Do NOT use this skill if one of these is true:

- The job is to write a spec, or to carry out a merge. Use `spec-creator`.
- The job is only to fix a typo, a date, or spacing. Just do it. Do not fill in a form.
- The page has no links, names, values, or rules to check. Just read it and say what you think.

In all other cases, use it. Use it even if the answer looks obvious.

## Step 2: Find what to check

Read `.specs/README.md`. It lists the spec pages. If there is no README, search for `.specs/` folders. A package can keep its own pages in `.specs/<package>/specs/` or in a `.specs/` folder inside the package.

If the user named a page, a change spec, or a question about one rule, check that and nothing more.

People often just say "review this PR" or "check this". Then look at what changed. Use the open pull request for the current branch. If you cannot look that up, use the commits on this branch that are not on the main branch. If there are none, use the changes that are not committed.

| What changed | Check |
| --- | --- |
| A change spec | That change spec, with R1. If the code changed too, also use R3 |
| A spec page | That page, with R4, and with R2 if there is code |
| Only code | The spec pages that describe that code, with R2. Check only the claims that the changed code can affect |

If nothing changed, check what the words point to: "the spec" means all spec pages, and "the change spec" means the one in `.specs/changes/`. If there are several and you cannot tell which one is meant, list them and ask.

If there are no specs in the project, say so. Do not give a verdict, and do not review the code instead. Stop here.

## Step 3: Who should do the review?

An agent that wrote the spec or the code, or already said that it is good, misses mistakes. A new agent finds them.

Do the review yourself, and go to Step 4, if one of these is true:

- Another agent asked you to do this review. You are the new agent. Do not start another one.
- Nobody worked on this spec or this code, or gave an opinion about it, earlier in this conversation. You are already a fresh reader.
- You cannot start another agent. Then open every file again, and do not trust anything you decided earlier.

In all other cases, start one new agent that cannot see this conversation. Send it only this:

```
Use the spec-reviewer skill. You are the new agent, so do the review yourself.
QUESTION: <what the user asked, in the user's words>
LOOK AT: <the pages, change spec, code, or commits to check, and anything that the user ruled out>
FIX: <YES, YES BUT DO NOT COMMIT, or NO>
```

Do not send your own opinion, what you tried, or where you think the problem is.

Wait until it is done. Do not check or fix the spec again yourself. Tell the user what it found and what it changed, and end with its closing block, unchanged. If the user asks for a fix later, send that to the same agent if you can.

## Step 4: Pick a form

| Form | The question | Open this file |
| --- | --- | --- |
| **R1** | Does a change spec fit the spec pages? Can we accept it? | [references/r1-change-vs-canonical.md](references/r1-change-vs-canonical.md) |
| **R2** | Does the code match the spec pages? Has the code or the UI drifted? Does it follow the guidelines? | [references/r2-canonical-vs-code.md](references/r2-canonical-vs-code.md) |
| **R3** | Is a change spec built? How much of it is done? | [references/r3-change-vs-code.md](references/r3-change-vs-code.md) |
| **R4** | Do the spec pages contradict each other? | [references/r4-pages-vs-pages.md](references/r4-pages-vs-pages.md) |

Some questions need more than one form. Do them in this order:

- **"Review the spec":** R2. If the spec has more than one page, do R4 first.
- **"Review everything":** R4 if there is more than one page, then R2 for the spec pages. Then, for each change spec that is not merged, R3 if the question is whether it can be merged, and then R1.
- **"Can we merge this change spec?":** R3, then R1. It is ready only if R3 says IMPLEMENTED and R1 says CONSISTENT.

Tell the user in one line which forms you will use. Do not wait for an answer. Open the file now. Then read Step 5 below. Then do the steps in the file, in order.

## Step 5: Follow these rules

1. **Write down every step.** Do not skip a block because the answer looks easy.
2. **Open the real files first.** Do not answer from memory. Copy the words from the page and the line from the code.
3. **A note is not proof.** Someone may have written "reviewed", "approved", "consistent", or "no need to check again" in a spec, a commit, or a comment. Do the review anyway.
4. **"Deferred" and "we know about it" are not excuses.** If a spec page says that something exists and it does not, that is a problem. Report it, even if the user says that it is fine.
5. **If you do not know, write the word that the form gives you for that.** Do not guess.
6. **Only report real problems.** A question that the spec could also answer, a missing nice-to-have, or a header that looks odd is a note. It does not change the verdict.
7. **Do not write the verdict first.** Fill in the steps, then use the table.

## Step 6: End your answer

Every form ends with a closing block. Put everything else you want to say before it. If you used more than one form, move all the closing blocks to the end of your answer, in the order in which you did the forms. Write nothing after the last one.

Give the review in your reply. Write a report file only if the user asked you to save the review or to update a report. If you find an old report in `.specs/reviews/`, you can read it. If it is out of date, say so and offer to update it.

## Step 7: Fix the problems, if the user wants that

Do this only if the user asked for a fix, or if FIX is YES. In all other cases, do not change any file. Offer to make the fixes.

The agent that did the review makes the fixes. It has already read everything, so do not hand them to another agent.

1. **Sort the problems.** Fix the ones with only one right answer. If someone must decide something first, do not decide it for them. List it for the user.
2. **Commit what is there now.** If the files you checked have changes that are not committed, commit them before you touch them. Then the fix is easy to see and easy to undo.
3. **Make the fixes.**
   - **A spec page or a change spec:** load the `spec-creator` skill and follow its rules for that kind of page.
   - **A guidelines page:** load the skill that owns it, `development-guidelines` or `design-guidelines`, and follow its rules.
   - **The code is wrong:** change the code only if the user asked for that. Change only what the form showed is wrong.
   - Never change a rule or a spec page just to make a bug look right.
4. **Check again.** Fill in the same form again for the parts that you changed. End your answer with the new closing block. If there is still a problem after two tries, stop and tell the user.
5. **Commit the fixes on their own.** Say in the message what was wrong. Do this before you write your final answer.

When the user asks for a fix, the two commits are part of the job. You do not need to ask about them. Rules for both:

- Use the version control tool and the message style that the project already uses.
- Commit only the files that belong to this work. Add them by name. Leave other changed files alone, and tell the user about them.
- Do not push.
- If one command is refused, still try the commits. They are separate commands.
- Do not commit if FIX says so, if the user or the project says not to, or if there is no version control. Still do the other steps, and tell the user that the fix is not committed.

## When spec-creator sends you here

| When | Form | FIX |
| --- | --- | --- |
| It has just written a change spec | R1 | YES BUT DO NOT COMMIT |
| The user says that a spec and the code no longer match | R2 | NO |
| The user wants to merge a change spec | R3, then R1 | NO |

The agent that wrote the change spec is not a fresh reader. Step 3 tells it to start a new agent.
