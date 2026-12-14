# ADR-002 : Le thème Aucoin lit aucoin-ui, pas aucoin-design-tokens en direct

## Contexte

Dans Keycloak, les web components servent peu : les champs de connexion restent des `<input>` natifs pour les
gestionnaires de mots de passe et l'autofill des passkeys, les consoles `account` et `admin` sont des applications React
PatternFly réglées d'abord par variables CSS, et les emails n'ont ni JavaScript ni web component. Un thème est surtout
un report de variables vers Keycloak. sgdf-ui repose sur Web Awesome et expose ses valeurs en variables `--wa-*`.

## Décision

Le thème Aucoin lit `aucoin-ui`, un design system Lit + Web Awesome alimenté par `aucoin-design-tokens`, comme sgdf-ui.

## Conséquences

Les deux thèmes lisent les mêmes variables `--wa-*`, chacune avec les valeurs de son design system.
