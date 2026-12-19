# CLAUDE.md

Keycloak themes of Luc Aucoin: complete themes (login, email, account, admin). A theme takes its visual values from an
external source pinned on a tag; it never defines colours, typography or components of its own. No brand here.

Themes: `sgdf` (login, account, admin, email), based on `sgdf-ui` (`gitlab.com/sgdf/projets-benevoles/sgdf-ui`), and
`aucoin` (login, email; account and admin planned), based on `@laucoin/aucoin-design-system` (ADR-008). Both sources are
Lit + Web Awesome web components. `shared` is not selectable: it holds the login pages and the email template both
themes inherit.

The general rules (languages, posture, code, tests, workflow, git, bans) are written once, in the user's global
configuration: `dotfiles/ai/AGENTS.md` of `laucoin/Ponos`. This file only adds what is specific to this repository.

## Structure

| Path              | Content                                                                                  |
| ----------------- | ---------------------------------------------------------------------------------------- |
| `themes/`         | Native Keycloak themes, one folder per theme                                             |
| `Dockerfile`      | The published image: Keycloak version pinned in `FROM`, theme JAR built in a Node stage  |
| `META-INF/`       | Descriptor of the theme JAR: each theme and its types                                    |
| `copy-sources.sh` | Copies the visual sources from `node_modules` into the themes, run by `pnpm install`     |
| `compose.yaml`    | Local Keycloak built from `Dockerfile` on PostgreSQL, `themes/` mounted, theme cache off |
| `data/`           | Local PostgreSQL data, never committed                                                   |
| `.env.example`    | Local variables of `compose.yaml`, copied to `.env`; passwords stay empty                |

## Keycloak rules

- Override the least: what Keycloak offers (theme properties, CSS, message keys) before rewriting a page. Every
  rewritten or copied upstream page is listed in the theme's `README.md` with the Keycloak version it comes from.
- Emails: no JavaScript, no web component. Only there, the values of the source are copied, in the `theme.properties` of
  the `email` type (ADR-005).
- No colour, size, font or duration written in a theme: every visual value comes from the theme's pinned source, taken
  as it is (ADR-004). A value the source lacks is listed in the theme's `README.md`. In `sgdf`, a client's brand colours
  the main button and the photo veil of the sign-in page, nothing else (ADR-006). In `aucoin`, a client's colour applies
  to the whole sign-in page (ADR-009).
- Sign-in never breaks: `autocomplete` attributes, password managers, passkeys (`webauthn` autofill), keyboard use,
  focus visible, WCAG 2.2 AA in light and dark (no tool checks it: ratios are computed and given in the PR). Exception:
  a gap inherited from Keycloak that properties, CSS or messages cannot fix is listed in the theme's `README.md` with
  its criterion and the upstream Keycloak issue; a gap the visual source assumes by its own decision is listed there
  with its criterion and that decision (ADR-004); a gap the theme introduces is a blocker.
- Every label is a Keycloak message key; a new key exists in French and English.
- The `ui-designer` and `keycloak` agents challenge every change before it is written. A visual source upgrade and a
  theme change go in separate commits. `sgdf-ui`, `laucoin/aucoin-design-tokens` and `laucoin/aucoin-habitat` are
  readable for reference.
- Keycloak version pinned only in the `FROM` of `Dockerfile`: local and remote run the same image. A bump is a dedicated
  PR (`upgrade-keycloak` skill).

## Versions

- The PR title becomes the commit on `main`; its type sets the version. Breaking: a theme or message key removed, or a
  Keycloak version dropped. `feat`: a theme, type or page added. `fix`: a visual fix.
- `pnpm install`, `./build-image.sh` and `docker compose` need `NODE_AUTH_TOKEN`, a GitHub token with `read:packages`,
  in the environment (ADR-007). `@laucoin/*` is the only scope exempt from the minimum release age
  (`pnpm-workspace.yaml`).
- Image `ghcr.io/laucoin/aucoin-keycloak`, published by `.github/workflows/image.yml`, never by hand:
  - each PR of this repository (not Dependabot): `pr-<number>`, named in a PR comment, deleted when the PR closes;
  - each push on `main`: `main` and `main-kc<keycloak>`;
  - each release: `X.Y.Z`, `X.Y.Z-kc<keycloak>` and `latest`; only the 5 highest versions are kept in the registry;
  - each push on `main` while the highest `X.Y.Z` has no image on the current Keycloak: it is rebuilt on it, without a
    new tag (a Keycloak bump, or a retry after a failed run).

## Checks

- `pnpm format:check`, and `./build-image.sh <tag>` (builds the image, checks Keycloak starts) when `Dockerfile`,
  `META-INF/` or the theme build changes.
- Every touched page tried in the local Keycloak (`docker compose up`), light and dark, keyboard only.
