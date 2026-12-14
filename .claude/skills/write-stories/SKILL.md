---
name: write-stories
description:
  Splits a validated epic into stories, then writes and validates them one by one as GitHub sub-issues labelled story,
  following .github/ISSUE_TEMPLATE/story.yml. Ends with the definition of ready of the epic. Use right after an epic is
  validated.
---

# Write the stories

Two loops: first **all** stories are written and validated, one by one; only then does coding start.

## Steps

1. Propose the split as a list of titles: one theme type or one coherent group of pages per story, each usable in the
   local Keycloak on its own. Wait for the user's validation of the list.
2. For each story, in order:
   1. Fill `story.yml`, in French: epic, goal ("En tant que …, je veux … afin de …"), pages concerned.
   2. Acceptance criteria in Gherkin, one scenario per behaviour, testable in the local Keycloak. Cover nominal, error,
      light and dark, keyboard only.
   3. States and errors: what the user sees for each error and what they can do next.
   4. Tasks: prerequisites without value on their own, one commit each, as checkboxes. Never an issue of their own.
   5. Show the story, wait for validation, create it as a sub-issue of the epic with label `story`.
3. Check the definition of ready of the epic, box by box. Any unchecked box blocks coding.

## Rules

- A validated story is never split again.
- Target 200 to 400 lines per story, generated files excluded. Bigger: split before validation.
