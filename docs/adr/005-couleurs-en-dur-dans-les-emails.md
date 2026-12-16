# ADR-005 : Les couleurs de la source sont recopiées dans les emails

## Contexte

Un thème ne définit aucune valeur visuelle, il lit celles de sa source. Or beaucoup de messageries ignorent les
variables CSS et les feuilles de style externes : un email qui lit les jetons de sgdf-ui y perd ses couleurs.

## Décision

Un email, et lui seul, porte les valeurs de sa source en toutes lettres. Elles sont écrites à un seul endroit, le
`theme.properties` du type `email`, chacune au nom de son jeton. Le logo est une image PNG tirée de la source et servie
par Keycloak, avec le nom du realm en texte à côté.

## Conséquences

- À chaque montée de la source, ces valeurs et le logo sont comparés à ses jetons, dans la même PR.
- Une image bloquée ne retire rien d'utile à l'email.
