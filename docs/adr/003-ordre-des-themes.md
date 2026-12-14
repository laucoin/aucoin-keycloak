# ADR-003 : Le thème sgdf passe avant le thème Aucoin

## Contexte

sgdf-ui est publié ; `aucoin-ui` ne l'est pas ([ADR-002](002-source-visuelle-aucoin.md)).

## Décision

Le thème sgdf est fait en premier, le thème Aucoin ensuite.

## Conséquences

Le thème sgdf est le premier à reporter les variables `--wa-*` vers Keycloak.
