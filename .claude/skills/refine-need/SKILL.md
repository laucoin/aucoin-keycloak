---
name: refine-need
description:
  Entry of the workflow for a raw need. Turns a raw need from the user into a validated restatement, after the ux,
  ui-designer and keycloak agents have challenged it, then hands over to write-epic or to a single issue. Use when the
  user describes something they want and no issue exists yet.
---

# Refine a need

The need is not ready until the `ux`, `ui-designer` and `keycloak` agents are convinced and the user has validated their
restatement.

## Steps

1. Read `CLAUDE.md` and the ADRs the need touches. Look at open issues labelled `epic` or `story`: the need may already
   exist.
2. Run the `ux`, `ui-designer` and `keycloak` agents, each with the raw need and only the context they ask for.
3. Bring their challenges back to the user, **at most 3 questions per turn**. Prefer a recommendation to an open
   question.
4. Repeat until no agent has anything blocking left.
5. Show the user the restatement: goal, pages and states, visual source mapping, files overridden. Wait for an explicit
   validation.
6. A whole theme or several types: hand over to `write-epic`. A single page: write one issue from
   `.github/ISSUE_TEMPLATE/story.yml` without the epic field; a defect: from `bug.yml`. Then `deliver-issue`.
7. A decision that changes a rule: plan an ADR (`write-adr`).

## Rules

- Never write code or issues at this stage.
- Refuse "everything at once": one theme per epic.
- Separate what the need must do from nice-to-haves; nice-to-haves go to a later issue.
