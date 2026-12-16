# Thème sgdf

Thème natif Keycloak aux couleurs et polices de [sgdf-ui](https://gitlab.com/sgdf/projets-benevoles/sgdf-ui), sans
composant ni page réécrite.

| Élément         | Valeur                                                                      |
| --------------- | --------------------------------------------------------------------------- |
| Source          | `@sgdf/ui` 2.5.0 (registre npm GitLab) : `fonts.css`, `tokens.css`, polices |
| Base Keycloak   | 26.8.2                                                                      |
| Types           | `login` (hérite de `keycloak.v2`)                                           |
| Pages réécrites | Aucune                                                                      |

## Fonctionnement

- `common/resources/sgdf-ui/` est copié depuis `node_modules` par `pnpm install` (jamais commité).
- `common/resources/css/patternfly.css` reporte les variables `--sgdf-*` sur celles de PatternFly 5, en clair comme en
  sombre : les jetons de sgdf-ui suivent d'eux-mêmes le mode du système.
- `login/resources/css/login.css` règle ce que la page de connexion de Keycloak expose en plus : fond, nom du realm et
  bandeau de la carte.

## Réglage du realm

Laisser le mode sombre autorisé (_Realm settings_ > _Themes_ > _Dark mode_). Désactivé, PatternFly resterait clair quand
sgdf-ui passe en sombre avec le système.

## Écarts assumés par sgdf-ui

Repris tels quels ([ADR-004](../../docs/adr/004-source-visuelle-non-denaturee.md)). Décision 1 de l'ADR 3 de sgdf-ui («
Couleurs, tokens et thèmes ») : « Les couleurs de la charte ne sont pas modifiées […] Un écart de contraste est
documenté, chiffré et testé, pas corrigé dans le composant ». Le lien (`--sgdf-color-link`) et les couleurs d'état sont
des couleurs de la charte que sgdf-ui garde identiques dans les deux modes.

| Où                                 | Mode   | Contraste | Critère WCAG 2.2 |
| ---------------------------------- | ------ | --------- | ---------------- |
| Message d'erreur sous un champ     | sombre | 3,86:1    | 1.4.3            |
| Lien (`--sgdf-color-link`)         | sombre | 3,76:1    | 1.4.3            |
| Icône d'une alerte d'avertissement | clair  | 2,47:1    | 1.4.11           |
