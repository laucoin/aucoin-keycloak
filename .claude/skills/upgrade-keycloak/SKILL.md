---
name: upgrade-keycloak
description:
  Moves the themes to a new Keycloak version in one dedicated pull request - upstream changes, overridden templates
  diffed, message keys, every page tried. Use on a Dependabot pull request that bumps Keycloak, when the user asks to
  upgrade Keycloak, or when a Keycloak security release is out.
---

# Upgrade Keycloak

## Steps

1. Read the release notes and upgrade guide of every version between the pinned one (`FROM` of `Dockerfile`) and the
   target; list what touches themes (base themes, theme properties, messages, CSP).
2. Run the `keycloak` agent on that list and on the themes.
3. For each overridden template listed in a theme's `README.md`: diff upstream old version against new version, and
   carry the upstream change into the override. Update the version in the list.
4. New upstream message keys that a theme overrides: add them in French and English.
5. Bump the image tag in the `FROM` of `Dockerfile`.
6. Try every page of every theme in the local Keycloak: light and dark, keyboard only, sign-in with password and with a
   passkey.
7. One PR, type `chore`: the Dependabot PR completed on its own branch, or a new one. Expected version: none, the merge
   rebuilds the highest release image with the new Keycloak; major if a theme change is needed that drops an older
   Keycloak.
8. Remind the user that merging regenerates the highest release image: its themes must work on the new Keycloak.

## Rules

- One Keycloak version per PR; never mixed with a theme change.
- A security release is applied before any other work.
