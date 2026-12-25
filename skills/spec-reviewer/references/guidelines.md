# Guidelines pages, and how things look

Use this together with [form R2](r2-canonical-vs-code.md) when you check code or a UI against a guidelines page, or when a claim is about how something looks or behaves on screen. Fill in form R2, and change its steps like this.

**Stop first if there is nothing to check.** If the rules are for a UI or code that does not exist yet, say that the rules do not apply yet, give no verdict, and stop. This is also true if the guidelines page has the status `Implemented`: that status means that the rules are agreed. But if another page says that the UI exists and it does not, that is MISSING.

## Step 1: Find the rules that apply

Read the guidelines page for the whole project. Then read the page of the package, if there is one, and its Decisions. Some projects also have a separate page for mobile.

- A package may have its own rule if its page says that this is an adopted difference. Check the package against its own rule.
- A package may not make a shared rule weaker when the shared page says so, or when the rule is about accessibility.
- Two values for the same rule, with nothing that says when each applies, contradict each other.

In the last two cases, write `POLICY CONFLICT: <both places>`. Do not choose a winner. Someone must decide.

Add this to the Step 1 block of R2:

```
SCOPE: <the screens, components, or files you check>
VERSION: <the commit or version of the code, or UNKNOWN>
EVIDENCE: <screenshots, test results, or review records you have, and the version they are for, or NONE>
```

## Step 2: Check each rule in each place

A guidelines page has two kinds of claims:

- **A rule,** such as "every button is at least 48 px high". That the page has the rule does not prove that the code follows it. Find every place where the rule applies. Write one CLAIM block for each place that breaks it, and one block for the places that follow it.
- **A fact,** such as "CI runs the tests". Open the file that would prove it. If it is not there, write MISSING.

What proves a claim:

| Claim | Proof |
| --- | --- |
| A color, size, font, or spacing | The style that the element really gets. A token that exists but is not used proves nothing |
| Keyboard focus and order | The source, if it shows it clearly. If not, a test with a keyboard |
| Fits on a small screen, large text, no clipping, movement | A screenshot or a test of this version |

- If the source already shows that the rule is broken, write MISMATCH. You do not need a screenshot for that.
- If the proof is missing, write UNVERIFIED, and say which check is needed: the screen, the size, and the state.
- If the proof is for an older version, look at what changed since then. If the code for this rule changed, or if you cannot tell, the old proof does not count. Write UNVERIFIED.
- One screenshot proves one screen in one state. It does not prove the whole app.
- Run a check only if the project already has it. Do not install tools. Do not say that you ran a check that someone else ran.

## Step 3: Look for things that have no rule

List components and patterns on these screens that no rule covers, such as a toast. Write UNSPEC'D. Do not say that they are wrong. Ask if they are meant to be there.

## Step 4: Decide the fix

| What is wrong | The fix |
| --- | --- |
| The code breaks a rule | Change the code. Keep the rule, even if the gap is already known or deferred |
| The code breaks a rule, but an accepted decision says that the rule changed | Change the guidelines page to match the decision |
| POLICY CONFLICT, or no rule | Ask the user |
| UNVERIFIED | Do the check that is missing |

Code alone never shows that a rule changed. You need a decision that someone with the right to do so accepted.

Judge only by the written rules. Do not use your own taste.

## Report files

Give the review in your reply. If the user asked you to save it or to update a report:

- If there is already a report about this, update that one. Keep the old results and their dates, and add the new ones. Do not write a second file.
- If there is none, write `.specs/reviews/YYYY-MM-DD-<scope>-design-drift.md` (or `-guidelines.md` for code).
- For evidence about the UI, use the columns in [the evidence record](../../design-guidelines/references/evidence-template.md).

Put every step of the form in the file, and what you did not check.
