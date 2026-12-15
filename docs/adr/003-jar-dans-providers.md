# ADR-003 : Un thème entre dans l'image sous forme de JAR dans providers/

## Contexte

L'image publiée doit contenir ses thèmes, et la régénération d'une version (`image.yml`) ne fait que récupérer le tag et
lancer `docker build`. Un JAR sert aussi à un Keycloak existant, géré par quelqu'un d'autre.

## Décision

Les thèmes sont empaquetés en JAR, construit dans `docker build` et copié dans `/opt/keycloak/providers/`.

## Conséquences

Le même JAR est publié avec chaque version pour un Keycloak existant.
