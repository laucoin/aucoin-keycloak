# ADR-008 : aucoin-design-system est la source visuelle du thème Aucoin

## Contexte

Deux sources sont possibles : les jetons seuls (`aucoin-design-tokens`), ou le design system construit dessus, qui leur
donne un rôle (bouton, champ, message, lien, focus) en clair et en sombre.

## Décision

Le thème `aucoin` lit `@laucoin/aucoin-design-system` : ses feuilles de thème, plus les jetons et les polices qu'il
apporte. Ses composants, des web components, ne sont pas utilisés : les pages de Keycloak gardent leur HTML. Les
variables du design system sont reportées sur celles de PatternFly.

Le design system active son mode sombre par un attribut `data-theme`, Keycloak par la classe `pf-v5-theme-dark`. Ce seul
sélecteur est remplacé à la copie des fichiers ; leurs valeurs restent intactes (ADR-004).

## Conséquences

- Le thème suit le mode sombre de Keycloak, y compris quand un realm le désactive.
- Si une version du design system change ce sélecteur, la copie échoue au lieu de perdre le mode sombre.
- Une montée vers une version de Keycloak sur PatternFly 6 demande de refaire le report et de changer la classe.
