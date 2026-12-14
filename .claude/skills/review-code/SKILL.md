---
name: review-code
description:
  Single AI review of a diff on the axes of CLAUDE.md, scored out of 100, each finding citing its rule or ADR. Runs only
  after the automated checks are green. Use before opening any pull request, or when the user asks for a review.
---

# Review the code

## Scope

- Default: `git diff main...HEAD`.
- Only touched lines are scored; gaps in untouched code are listed as debt, without deduction.
- Diff too large for one pass: stop and say so.
- Run the automated checks first. Red checks: stop, no review.

## How

Run the `reviewer` agent on the diff, with `CLAUDE.md`, the ADRs the diff touches and [checklist.md](checklist.md). It
answers every check of the checklist, axis by axis: K Keycloak, D visual source, X accessibility, I translations, G
security, T tooling, S simplicity.

- Each check: `pass`, `fail` or `n/a`, with the file and line that proves it. No evidence = `fail`.
- A `fail` is a finding. Severity: blocker if it breaks a rule of `CLAUDE.md` or an ADR, should-fix if it makes the
  theme harder to read, change or upgrade, nit otherwise.
- Checks marked "Tool" are not re-done by hand: the reviewer confirms the tool ran green on this diff.

## Scoring

- Each axis starts at 100: blocker −40, should-fix −10, nit −2.5, floor 0.
- An axis below 100: fix with the user, then re-run that axis before the next one.
- Output: one line per axis with its score, then the table of `fail` checks (id, file:line, fix), then the list of `n/a`
  ids.
