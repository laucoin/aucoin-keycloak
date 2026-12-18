# CLAUDE.md

Keycloak themes of Luc Aucoin: complete themes (login, email, account, admin). A theme takes its visual values from an
external source pinned on a tag; it never defines colours, typography or components of its own. No brand here.

Themes: `sgdf` (login, account, admin, email), based on `sgdf-ui` (`gitlab.com/sgdf/projets-benevoles/sgdf-ui`), and
`aucoin` (login; account, admin and email planned), based on `@laucoin/aucoin-design-system` (ADR-008). Both sources are
Lit + Web Awesome web components. `shared` is not selectable: it holds the login pages both themes inherit.

The general rules (languages, posture, code, tests, workflow, git, bans) are written once, in the user's global
configuration: `dotfiles/ai/AGENTS.md` of `laucoin/Ponos`. This file only adds what is specific to this repository.

## Open decisions

Not decided yet; never assume an answer. Each one is settled with the user, then recorded by `write-adr`.

None.

## Languages

- Keycloak messages: `messages_fr.properties` first, then English.

## Structure

| Path              | Content                                                                                  |
| ----------------- | ---------------------------------------------------------------------------------------- |
| `themes/`         | Native Keycloak themes, one folder per theme                                             |
| `docs/adr/`       | One decision per file, `NNN-title.md`, in French                                         |
| `Dockerfile`      | The published image: Keycloak version pinned in `FROM`, theme JAR built in a Node stage  |
| `META-INF/`       | Descriptor of the theme JAR: each theme and its types                                    |
| `copy-sources.sh` | Copies the visual sources from `node_modules` into the themes, run by `pnpm install`     |
| `compose.yaml`    | Local Keycloak built from `Dockerfile` on PostgreSQL, `themes/` mounted, theme cache off |
| `data/`           | Local PostgreSQL data, never committed                                                   |
| `.env.example`    | Local variables of `compose.yaml`, copied to `.env` (never committed)                    |
| `.claude/`        | Agents, skills and permissions of this repository                                        |

## Keycloak rules

- Override the least: what Keycloak offers (theme properties, CSS, message keys) before rewriting a page. Every
  rewritten or copied upstream page is listed in the theme's `README.md` with the Keycloak version it comes from.
- Emails: no JavaScript, no web component. Only there, the values of the source are copied, in the `theme.properties` of
  the `email` type (ADR-005).
- No colour, size, font or duration written in a theme: every visual value comes from the theme's pinned source, taken
  as it is (ADR-004). A value the source lacks is listed in the theme's `README.md`. In `sgdf`, a client's brand colours
  the main button and the photo veil of the sign-in page, nothing else (ADR-006).
- Sign-in never breaks: `autocomplete` attributes, password managers, passkeys (`webauthn` autofill), keyboard use,
  focus visible, WCAG 2.2 AA in light and dark (no tool checks it: ratios are computed and given in the PR). Exception:
  a gap inherited from Keycloak that properties, CSS or messages cannot fix is listed in the theme's `README.md` with
  its criterion and the upstream Keycloak issue; a gap the visual source assumes by its own decision is listed there
  with its criterion and that decision (ADR-004); a gap the theme introduces is a blocker.
- Every label is a Keycloak message key; a new key exists in French and English.
- Keycloak version pinned only in the `FROM` of `Dockerfile`: local and remote run the same image. A bump is a dedicated
  PR (`upgrade-keycloak` skill).

## Versions

- Semver tags `X.Y.Z`, without a `v` prefix, computed by semantic-release from the commits of `main` when the user runs
  the `Release` workflow (`.github/workflows/release.yml`), never by hand. Its notes go to the GitHub Release and
  `CHANGELOG.md`.
- Major: a theme or message key removed, or a Keycloak version dropped (`!` after the type). Minor: a theme, type or
  page added (`feat`). Patch: a visual fix (`fix`).
- Every PR says which bump it calls for, and its title carries the matching type.
- Image `ghcr.io/laucoin/aucoin-keycloak`, published by `.github/workflows/image.yml`, never by hand:
  - each PR of this repository (not Dependabot): `pr-<number>`, named in a PR comment, deleted when the PR closes;
  - each push on `main`: `main` and `main-kc<keycloak>`;
  - each release: `X.Y.Z`, `X.Y.Z-kc<keycloak>` and `latest`; only the 5 highest versions are kept in the registry;
  - each push on `main` while the highest `X.Y.Z` has no image on the current Keycloak: it is rebuilt on it, without a
    new tag (a Keycloak bump, or a retry after a failed run).
- Keycloak, PostgreSQL, npm and GitHub Actions bumps come from Dependabot PRs; the user merges them by hand, never an
  automatic merge. Dependabot PRs are exempt from the issue, branch and commit naming rules.

## Way of working

- Epic = one theme (or one cross-theme change); story = one theme type or one coherent group of pages, usable in the
  local Keycloak on its own. A small fix uses `story.yml` without its epic.
- Acceptance criteria are testable in the local Keycloak and cover light and dark, keyboard only.
- Visual source upgrades and theme changes in separate commits.
- The `ui-designer` and `keycloak` agents challenge every change before it is written.

| Agent         | Use                                                                               |
| ------------- | --------------------------------------------------------------------------------- |
| `ui-designer` | Challenges the mapping of the visual source, accessibility and messages of a page |
| `keycloak`    | Challenges every override and its cost at the next Keycloak upgrade               |
| `reviewer`    | Fresh-context review of a diff, from `review-code`                                |

`upgrade-keycloak` is the only skill of this repository.

## Expected code

- Keycloak and the visual source first; a custom template, script or build step only when neither fits.
- No third-party script or font loaded from a CDN: everything is served by Keycloak.

## Review before PR

1. Automated checks, blocking: `pnpm format:check`, and `./build-image.sh <tag>` (builds the image, checks Keycloak
   starts) when `Dockerfile`, `META-INF/` or the theme build changes.
2. Every touched page tried in the local Keycloak (`docker compose up`), light and dark, keyboard only.
3. Then `review-code`, with the checklist `.claude/skills/review-code/checklist.md`.
4. "Attack surface" epics: sign-in, registration, credentials, account.

## Setup

- Docker runs the local Keycloak.
- `NODE_AUTH_TOKEN`, a GitHub token with `read:packages`, is needed by `pnpm install`, `./build-image.sh` and
  `docker compose` (ADR-007). It is read from the environment, never written in a file of this repository.

## AI permissions

Also allowed: read `laucoin/aucoin-design-tokens`, `laucoin/aucoin-habitat` and `sgdf-ui` for reference.

## Forbidden

- Rewriting a Keycloak page that properties, CSS or messages could handle.
- Committing `.env`; `.env.example` lists the variables and leaves every password empty, even local ones.
