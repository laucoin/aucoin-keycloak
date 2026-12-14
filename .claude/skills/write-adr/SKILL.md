---
name: write-adr
description:
  Records one architecture decision as a file in docs/adr/. Use when the user takes a decision that changes or adds a
  technical rule, or when a story needs to depart from an existing ADR.
---

# Write an ADR

## Steps

1. Read `docs/adr/README.md`; take the next number.
2. Create `docs/adr/NNN-short-title.md` with three sections: Contexte, Décision, Conséquences. A few lines each.
3. A decision that replaces another: keep the old file, add a line linking to the new one, and the reverse.
4. Add the line to the index in `docs/adr/README.md`.
5. Update `CLAUDE.md` if the decision changes a rule an agent must follow on every task.

## Rules

- One decision per file.
- Present tense, what the system is; no history of hesitations.
- No time markers and no status words ("validated", "proposed").
