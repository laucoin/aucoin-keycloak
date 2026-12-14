---
name: check-issue
description:
  Entry of the workflow for an existing issue. Checks that an existing GitHub issue (epic, story or bug) is complete and
  feasible before any code, and rewrites it with the user when it is not. Use when the user points to an existing issue
  to work on.
---

# Check an existing issue

## Steps

1. Read the issue, its parent epic and its sibling stories.
2. Compare it with its template in `.github/ISSUE_TEMPLATE/`: every required field filled, acceptance criteria in
   Gherkin, states and errors described.
3. Check feasibility against `CLAUDE.md` and the ADRs: theme, visual source version, Keycloak version, pages to rewrite.
   Name any conflict with the rule or ADR it breaks.
4. Check the size: a story above 400 lines is split.
5. Report to the user in a short table: field, state (ok / missing / conflict), proposal.
6. Complete: hand over to `deliver-issue`. Incomplete: rewrite with the user (`write-stories` or `write-epic`), never
   silently.
