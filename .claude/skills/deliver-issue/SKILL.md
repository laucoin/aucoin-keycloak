---
name: deliver-issue
description:
  Delivers one validated story or issue end to end, task by task, up to an open pull request into main. Use when the
  issue is ready and the user asks to work on it.
---

# Deliver an issue

Implementation posture: everything the issue requires, nothing it does not ask for. A gap in the issue is reported, and
added only on the user's explicit order.

## Branch

1. Check the current branch for unpushed commits; list them (count and titles) and ask the user before moving on.
2. Base: `main`, up to date.
3. Name: `claude/<type>/<issue number>`. A user's branch (`<git-login>/…`) is never force pushed: ask the user.

## Before any template

Run the `keycloak` agent on the issue when it overrides a template or adds a theme type, and the `ui-designer` agent
when it changes how a page looks. Their restatement is the plan; a disagreement goes back to the user.

## Loop, one task then the issue itself

1. Write the simplest change, following `CLAUDE.md`: properties and CSS first, then a shared layout or component, then a
   page.
2. Try every touched page in the local Keycloak (`docker compose up`): light and dark, keyboard only, every state of the
   acceptance criteria.
3. Run the automated checks of `CLAUDE.md` ("Review before PR"). Green before committing.
4. Commit: Conventional Commits, `feat(#15-2): …` for task 2, `feat(#15): …` for the issue itself, summary in French.
5. Tick the task in the issue.

At most 5 commits. Above that, stop and tell the user the issue is too big.

## Before the pull request

1. Run `review-code` on the diff against `main`. Fix every blocker and should-fix; nits too.
2. Rebase with `--autosquash` so no `fixup!` commit is left.
3. Ask the user before pushing.
4. Open the PR into `main`, titled `<type>(#<issue>): <summary in French>` like a commit (never the issue's emoji
   title), with `.github/pull_request_template.md`: summary with `Closes #<issue>`, expected version, how to test,
   definition of done ticked honestly, screenshots light and dark.

## After review

Each remark fixes the faulty commit: `git commit --fixup=<sha>`, then `git rebase --autosquash main`. Never a new "fix
review" commit.
