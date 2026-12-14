# ADR-001 : Instructions des agents IA dans CLAUDE.md

## Contexte

Un seul fournisseur d'IA est utilisé ; un fichier de renvoi en plus n'apporte rien.

## Décision

Un seul fichier `CLAUDE.md` à la racine porte commandes, structure, règles et interdits (moins de 200 lignes) ; agents
et skills vivent dans `.claude/`.

## Conséquences

Un autre agent demanderait de renommer le fichier en `AGENTS.md`.
