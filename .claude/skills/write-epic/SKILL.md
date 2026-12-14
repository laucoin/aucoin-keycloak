---
name: write-epic
description:
  Step 2 of the workflow, after refine-need. Writes a GitHub issue labelled epic for one theme or one cross-theme
  change, following .github/ISSUE_TEMPLATE/epic.yml. Use when a need is validated and covers more than one story.
---

# Write an epic

An epic is one theme, or one change across themes, not split yet.

## Steps

1. Read `.github/ISSUE_TEMPLATE/epic.yml`; fill every field, in French (issues are read by the user).
2. **Goal**: what the end user gets, one or two sentences.
3. **Theme and visual source**: theme name, visual source (tokens or design system) and the tag it pins.
4. **Types and pages**: login, email, account, admin; the pages of each that the epic covers.
5. **Cross-cutting rules**: accessibility, light and dark, French and English messages, password managers and passkeys.
6. **Attack surface**: ticked as soon as a sign-in, registration, credential or account page changes. Then
   `/security-review` runs before the last merge.
7. **Doc and ADR**: list what must be written or updated.
8. Show the draft to the user and wait for validation before creating the issue.
9. Create the issue with label `epic`, then hand over to `write-stories`.

## Rules

- No time markers ("now", "later", "MVP") in the body.
- No validation status words ("validated", "proposed"): what is written is validated.
- One epic in progress at a time.
