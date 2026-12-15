# ADR-001 : Instructions des agents IA dans CLAUDE.md

## Contexte

Un seul fournisseur d'IA est utilisé ; un fichier de renvoi en plus n'apporte rien.

## Décision

Un seul fichier `CLAUDE.md` à la racine porte commandes, structure, règles et interdits (moins de 200 lignes) ; agents,
grille de relecture et skills propres au projet vivent dans `.claude/`. Les skills communs à tous les dépôts sont
définis une seule fois, dans la configuration globale de [Ponos](https://github.com/laucoin/Ponos).

## Conséquences

- Une correction d'un skill commun vaut pour tous les dépôts ; rien à recopier.
- Sans la configuration de Ponos, dépôt privé, l'IA n'a pas ces skills : les règles de `CLAUDE.md` restent valables.
- Un autre agent demanderait de renommer le fichier en `AGENTS.md`.
