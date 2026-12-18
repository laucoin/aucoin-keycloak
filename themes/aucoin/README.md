# Thème aucoin

Thème natif Keycloak aux couleurs et polices d'[aucoin-design-system](https://github.com/laucoin/aucoin-design-system),
sans ses composants : ce sont des web components en JavaScript
([ADR-008](../../docs/adr/008-source-visuelle-du-theme-aucoin.md)).

| Élément         | Valeur                                                                                              |
| --------------- | --------------------------------------------------------------------------------------------------- |
| Source          | `@laucoin/aucoin-design-system` 1.0.0, avec les jetons et polices d'`@laucoin/aucoin-design-tokens` |
| Base Keycloak   | 26.8.3                                                                                              |
| Types           | `login` (hérite de `keycloak.v2`)                                                                   |
| Pages réécrites | Aucune                                                                                              |

## Fonctionnement

- `common/resources/aucoin-design-system/` est copié depuis `node_modules` par `pnpm install` (jamais commité). Seul le
  sélecteur du mode sombre y est remplacé par celui de Keycloak.
- `common/resources/css/patternfly.css` reporte les variables du design system sur celles de PatternFly 5. Les messages
  reprennent `ads-callout` (fond teinté, bordure, texte assorti), les champs et boutons `ads-input` et `ads-button`.
- `login/resources/css/login.css` règle la page de connexion : une colonne centrée à même la page, sans carte ni ombre,
  le nom du realm au-dessus du titre. Champs et boutons ont la hauteur minimale de cible du design system
  (`--size-touch-minimum`, 48 px).

## Réglage du realm

_Realm settings_ > _Themes_ : _Login theme_ `aucoin`. Le mode sombre suit le système ; _Dark mode_ désactivé, la page
reste en clair. Le nom affiché est le _Display name_ du realm.

## Contrastes

Calculés sur les valeurs du design system 1.0.0.

| Où                                      | Clair   | Sombre  | Minimum |
| --------------------------------------- | ------- | ------- | ------- |
| Texte sur la page                       | 16,52:1 | 15,59:1 | 4,5:1   |
| Texte secondaire sur la page            | 7,29:1  | 8,82:1  | 4,5:1   |
| Texte secondaire sur une carte survolée | 6,29:1  | 6,22:1  | 4,5:1   |
| Texte d'un champ en lecture seule       | 15,10:1 | 14,13:1 | 4,5:1   |
| Lien et bouton secondaire sur la page   | 6,92:1  | 8,81:1  | 4,5:1   |
| Texte du bouton principal               | 6,92:1  | 8,81:1  | 4,5:1   |
| Erreur sous un champ                    | 8,15:1  | 7,63:1  | 4,5:1   |
| Message d'erreur                        | 8,86:1  | 7,25:1  | 4,5:1   |
| Message de réussite                     | 7,92:1  | 8,15:1  | 4,5:1   |
| Message d'avertissement                 | 7,68:1  | 9,46:1  | 4,5:1   |
| Message d'information                   | 5,97:1  | 6,21:1  | 4,5:1   |
| Infobulle                               | 16,52:1 | 14,13:1 | 4,5:1   |
| Bordure d'un champ sur la page          | 3,66:1  | 7,43:1  | 3:1     |
| Anneau de focus sur la page             | 5,66:1  | 9,34:1  | 3:1     |
| Anneau de focus sur une carte survolée  | 4,88:1  | 6,59:1  | 3:1     |

L'anneau de focus du bouton principal est détaché du bouton (`--focus-ring-offset`) : il se lit sur la page.

## Valeurs absentes de la source

| Valeur    | Usage                                                                       |
| --------- | --------------------------------------------------------------------------- |
| `22.5rem` | Largeur de la colonne du formulaire, la même que dans le thème `sgdf`       |
| `900`     | Graisse de Font Awesome, police d'icônes de Keycloak, pour l'icône d'erreur |

## Écarts hérités de Keycloak

| Où                                                                                                        | Critère WCAG 2.2 | Issue Keycloak       |
| --------------------------------------------------------------------------------------------------------- | ---------------- | -------------------- |
| Erreur sous un champ : annoncée et placée sous lui, mais sans lien dans le code (`aria-describedby`)      | 1.3.1            | À ouvrir             |
| Choix d'une méthode de connexion : la touche Entrée n'active pas la carte                                 | 2.1.1            | Corrigé après 26.8.3 |
| Choix d'une application d'authentification : impossible au clavier                                        | 2.1.1, 4.1.2     | Corrigé après 26.8.3 |
| Choix d'une organisation : pas de titre de page                                                           | 2.4.2, 2.4.6     | À ouvrir             |
| Choix d'une application d'authentification à réinitialiser : l'ordre du focus saute d'abord à la deuxième | 2.4.3            | Corrigé après 26.8.3 |
| Application d'authentification sans nom, affichée « unnamed »                                             | 3.1.2            | Corrigé après 26.8.3 |
| Codes de secours : « Warning alert », lu en anglais par un lecteur d'écran                                | 3.1.2            | À ouvrir             |
