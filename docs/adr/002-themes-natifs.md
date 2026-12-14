# ADR-002 : Thèmes natifs Keycloak, pas Keycloakify

## Contexte

La valeur d'une source comme sgdf-ui dans Keycloak tient à ses variables CSS, ses polices et sa CSS de base. Ses web
components servent peu : les champs de connexion restent des `<input>` natifs pour les gestionnaires de mots de passe et
l'autofill des passkeys, les consoles `account` et `admin` sont des applications React PatternFly, et les emails n'ont
pas de JavaScript. Keycloakify réécrit chaque page en React : le thème posséderait toutes les pages de connexion, et
chaque montée de Keycloak dépendrait de Keycloakify.

## Décision

Les thèmes sont des thèmes natifs Keycloak, pas Keycloakify.

## Conséquences

Les pages de Keycloak restent les siennes ; une montée de version touche les pages surchargées et le report des
variables sur PatternFly.
