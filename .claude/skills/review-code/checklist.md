# Review checklist

Every check has an id. The reviewer answers each one: `pass`, `fail` or `n/a`, with the file and line that proves it. A
check answered without evidence counts as `fail`. "Tool" means a blocking automated check already enforces it: the
reviewer only confirms the check ran green.

## K. Keycloak

| Id  | Check                                                                                                  | How to verify                                                 | Rule      |
| --- | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------- | --------- |
| K1  | No upstream page rewritten when properties, CSS or a message key could do it                           | For each rewritten page, the one-sentence reason it is needed | CLAUDE.md |
| K2  | Every rewritten or copied upstream page is listed in the theme's `README.md` with its Keycloak version | Compare rewritten pages with the list                         | CLAUDE.md |
| K3  | Field names, hidden inputs, form actions and WebAuthn scripts of the upstream page are kept            | Diff against upstream of the pinned version                   | CLAUDE.md |
| K4  | Emails: no script, no web component                                                                    | Read touched email files                                      | CLAUDE.md |

## D. Visual source

| Id  | Check                                                                                                              | How to verify                                                | Rule      |
| --- | ------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------ | --------- |
| D1  | No colour, size, font or duration written in the theme, except a value the source lacks, listed in its `README.md` | Grep `#[0-9a-f]{3,8}`, `px`, `rem`, `ms`, `rgb(` in the diff | CLAUDE.md |
| D2  | The visual source is pinned on a tag, never a branch or `latest`                                                   | Read the dependency or resource URL                          | CLAUDE.md |
| D3  | When the source has components, one is used before any custom styling of the same thing                            | Compare custom CSS selectors with the source's components    | CLAUDE.md |
| D4  | Light and dark both handled                                                                                        | Read the dark mode mapping for every touched variable        | CLAUDE.md |

## X. Accessibility (WCAG 2.2 AA)

A `fail` caused by Keycloak itself, that properties, CSS or messages cannot fix, is `n/a` when the theme's `README.md`
lists it with its criterion and the upstream Keycloak issue. A gap the visual source assumes by its own decision is
`n/a` when the theme's `README.md` lists it with its criterion and that decision (ADR-004). Otherwise it is a `fail`.

| Id  | Check                                                                                                                                        | How to verify                                                    | Rule      |
| --- | -------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------- | --------- |
| X1  | Every input has a label; errors identified in text, linked to their field and announced (3.3.1, 3.3.2, 4.1.3)                                | Read `label`, `aria-describedby`, `aria-invalid`, `role="alert"` | CLAUDE.md |
| X2  | `autocomplete` values kept (`username`, `current-password`, `new-password`, `one-time-code`, `webauthn`); paste never blocked (1.3.5, 3.3.8) | Read touched inputs                                              | CLAUDE.md |
| X3  | Focus visible, not hidden, in reading order; everything reachable with the keyboard (2.1.1, 2.4.3, 2.4.7, 2.4.11)                            | The PR says it was tried keyboard only                           | CLAUDE.md |
| X4  | Text contrast 4.5:1, large text 3:1, UI parts and focus rings 3:1, in light and dark (1.4.3, 1.4.11)                                         | Ratios computed and given in the PR                              | CLAUDE.md |
| X5  | Colour never the only signal (1.4.1)                                                                                                         | Read error and state styles                                      | CLAUDE.md |
| X6  | Reflow at 320 px, text at 200 %, targets 24 × 24 px (1.4.4, 1.4.10, 2.5.8)                                                                   | The PR says it was tried at 320 px and 200 % zoom                | CLAUDE.md |

## I. Translations

| Id  | Check                                                        | How to verify                                                 | Rule      |
| --- | ------------------------------------------------------------ | ------------------------------------------------------------- | --------- |
| I1  | No hard-coded text: every label is a message key             | Grep text nodes in touched pages                              | CLAUDE.md |
| I2  | Upstream keys reused; a new key exists in French and English | Compare `messages_fr.properties` and `messages_en.properties` | CLAUDE.md |

## G. Security

| Id  | Check                                                               | How to verify                        | Rule      |
| --- | ------------------------------------------------------------------- | ------------------------------------ | --------- |
| G1  | No script, font or style loaded from outside Keycloak               | Grep `http` in touched files         | CLAUDE.md |
| G2  | User values always escaped; no unescaped output of user input       | Read every output of user values     | CLAUDE.md |
| G3  | Error messages reveal nothing Keycloak does not (user exists, etc.) | Read new message keys and conditions | CLAUDE.md |
| G4  | No secret committed; passwords left empty in `.env.example`         | Grep `password`, `secret`, `token`   | CLAUDE.md |

## T. Tooling

| Id  | Check                                                                                                                 | How to verify                             | Rule      |
| --- | --------------------------------------------------------------------------------------------------------------------- | ----------------------------------------- | --------- |
| T1  | Shell scripts and workflow steps fail on error, quote every variable, never interpolate `${{ }}` inputs inside `run:` | Read each touched script and `run:` block | CLAUDE.md |
| T2  | Workflows declare the fewest `permissions:` they need                                                                 | Read each touched workflow                | CLAUDE.md |
| T3  | Every new command, script or variable is documented in `CLAUDE.md` or `README.md`                                     | Grep the new names in both files          | CLAUDE.md |
| T4  | `./build-image.sh` ran green when `Dockerfile`, `META-INF/` or the theme build changed                                | The PR says it ran                        | CLAUDE.md |

## S. Simplicity

| Id  | Check                                                                        | How to verify                                | Rule      |
| --- | ---------------------------------------------------------------------------- | -------------------------------------------- | --------- |
| S1  | Every new file, property or dependency answers the need of the issue (YAGNI) | Map each new file to an acceptance criterion | CLAUDE.md |
| S2  | No comment outside the allowed French ones, no dead or commented-out code    | Grep `<#--`, `/*`, `//` in the diff          | CLAUDE.md |
| S3  | Formatting                                                                   | Tool: `pnpm format:check`                    | CLAUDE.md |
