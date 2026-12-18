# ADR-009 : La couleur d'une application colore toute la page de connexion Aucoin

## Contexte

aucoin-design-system donne à chaque logiciel une couleur : sarcelle, bleu, indigo ou terre cuite. Elle s'applique d'un
bloc au bandeau, au bouton principal, aux liens et aux éléments actifs. L'ADR-006 limite au contraire la marque d'un
client au bouton principal et au voile de la photo, pour sgdf-ui.

## Décision

Dans le thème `aucoin`, la couleur d'un client s'applique en entier, telle que sa source la définit (ADR-004). Elle se
règle par client dans les textes du realm, comme la marque de `sgdf`, sans nouvelle version du thème. L'ADR-006 ne vaut
que pour le thème `sgdf`.

Les consoles et les emails restent en sarcelle : ils servent toutes les applications à la fois.

## Conséquences

- Une valeur absente ou inconnue donne la sarcelle : la connexion n'est jamais gênée.
- Une nouvelle couleur du design system est disponible à sa montée de version, après mesure des contrastes.
