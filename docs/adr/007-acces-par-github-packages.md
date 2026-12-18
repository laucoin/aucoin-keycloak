# ADR-007 : Le design system d'Aucoin est lu sur GitHub Packages, avec un jeton

## Contexte

`@laucoin/aucoin-design-system` est publié sur GitHub Packages, qui demande un jeton même pour un paquet public. L'image
construit ses thèmes elle-même (ADR-003) : elle a donc besoin de ce jeton, sans le garder.

## Décision

Le paquet est une dépendance épinglée sur une version exacte, comme celle de sgdf-ui. Le jeton vient de
`NODE_AUTH_TOKEN` partout : poste local, workflows (`GITHUB_TOKEN` avec `packages: read`) et `docker build`, où il est
un secret de build. Aucun fichier du dépôt ne le contient. Les jetons de design et les polices arrivent avec le design
system, sans dépendance directe.

## Conséquences

- Installer ou construire l'image demande un jeton ayant `read:packages` ; sans lui, la construction échoue.
- Une version d'un paquet `@laucoin` s'installe dès sa sortie, sans le délai de prudence que pnpm impose aux autres
  (`pnpm-workspace.yaml`) : ces paquets ont le même propriétaire que ce dépôt.
- Dependabot lit le registre avec son propre secret, `DEPENDABOT_PACKAGES_TOKEN`.
- Seules les 5 dernières versions du design system restent sur le registre : une version de ce dépôt épinglée sur une
  version supprimée ne se reconstruit plus sur un nouveau Keycloak. Son image et son JAR déjà publiés restent valables.
