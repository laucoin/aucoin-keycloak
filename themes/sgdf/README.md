# Thème sgdf

Thème natif Keycloak aux couleurs et polices de [sgdf-ui](https://gitlab.com/sgdf/projets-benevoles/sgdf-ui), sans
composant ni page réécrite.

| Élément         | Valeur                                                                       |
| --------------- | ---------------------------------------------------------------------------- |
| Source          | `@sgdf/ui` 2.5.0 (registre npm GitLab) : `fonts.css`, `tokens.css`, polices  |
| Base Keycloak   | 26.8.2                                                                       |
| Types           | `login` et `admin` (héritent de `keycloak.v2`), `account` (de `keycloak.v3`) |
| Pages réécrites | Aucune                                                                       |

## Fonctionnement

- `common/resources/sgdf-ui/` est copié depuis `node_modules` par `pnpm install` (jamais commité). Le logo SGDF n'y est
  qu'un symbole de sprite : `icons/logo.svg` en est extrait, tracés inchangés, pour la propriété `logo` des consoles.
- `common/resources/css/patternfly.css` reporte les variables `--sgdf-*` sur celles de PatternFly 5, en clair comme en
  sombre : les jetons de sgdf-ui suivent d'eux-mêmes le mode du système.
- `login/resources/css/login.css` règle ce que la page de connexion de Keycloak expose en plus : fond, nom du realm et
  bandeau de la carte.
- `common/resources/css/console.css` règle ce que les consoles de compte et d'administration fixent elles-mêmes : écran
  de chargement (couleurs écrites dans leur `index.ftl`), fond de page, barre du haut et barre latérale au bleu de
  navigation de sgdf-ui. Survol et élément courant de la barre latérale reprennent `sgdf-sidebar` (texte mêlé à 14 % et
  20 % au fond, coins arrondis, sans barre ni séparateur). Les 20 % servent aussi au fond du badge du realm courant et
  aux bords du menu utilisateur. Ces deux barres gardent les mêmes couleurs en clair et en sombre, anneau de focus
  compris ; seul un menu ouvert depuis la barre du haut suit le mode de la page. Le logo est peint en `--sgdf-nav-text`
  par-dessus l'image de Keycloak, qui ignore `currentColor`.

## Réglage du realm

Laisser le mode sombre autorisé (_Realm settings_ > _Themes_ > _Dark mode_). Désactivé, PatternFly resterait clair quand
sgdf-ui passe en sombre avec le système.

## Écarts assumés par sgdf-ui

Repris tels quels ([ADR-004](../../docs/adr/004-source-visuelle-non-denaturee.md)). Décision 1 de l'ADR 3 de sgdf-ui («
Couleurs, tokens et thèmes ») : « Les couleurs de la charte ne sont pas modifiées […] Un écart de contraste est
documenté, chiffré et testé, pas corrigé dans le composant ». Le lien (`--sgdf-color-link`) et les couleurs d'état sont
des couleurs de la charte que sgdf-ui garde identiques dans les deux modes.

| Où                                                | Mode     | Contraste | Critère WCAG 2.2 |
| ------------------------------------------------- | -------- | --------- | ---------------- |
| Message d'erreur sous un champ                    | sombre   | 3,86:1    | 1.4.3            |
| Lien (`--sgdf-color-link`)                        | sombre   | 3,76:1    | 1.4.3            |
| Icône d'une alerte d'avertissement                | clair    | 2,47:1    | 1.4.11           |
| Page courante dans la barre latérale des consoles | les deux | 1,79:1    | 1.4.11, 1.4.1    |

La page courante de la barre latérale ne se distingue que par son fond, comme dans `sgdf-sidebar` et `sgdf-nav-item`
(texte de navigation mêlé à 20 % au fond, sans barre ni graisse). Son texte garde 6,64:1 et Keycloak l'annonce aux
lecteurs d'écran (`aria-current`).

## Écarts hérités de Keycloak

| Où                                                       | Critère WCAG 2.2 | Issue Keycloak |
| -------------------------------------------------------- | ---------------- | -------------- |
| Texte de chargement des consoles, en anglais et sans clé | 3.1.2            | À ouvrir       |
