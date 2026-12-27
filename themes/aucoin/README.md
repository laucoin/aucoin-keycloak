# Thème aucoin

Thème natif Keycloak aux couleurs et polices d'[aucoin-design-system](https://github.com/laucoin/aucoin-design-system),
sans ses composants : ce sont des web components en JavaScript
([ADR-008](../../docs/adr/008-source-visuelle-du-theme-aucoin.md)).

| Élément         | Valeur                                                                                                                     |
| --------------- | -------------------------------------------------------------------------------------------------------------------------- |
| Source          | `@laucoin/aucoin-design-system` 1.5.0, avec les jetons et polices d'`@laucoin/aucoin-design-tokens`                        |
| Base Keycloak   | 26.8.3                                                                                                                     |
| Types           | `login` et `email` (héritent de [`shared`](../shared/README.md)), `account` (de `keycloak.v3`), `admin` (de `keycloak.v2`) |
| Pages réécrites | Aucune en propre ; connexion et emails viennent de [`shared`](../shared/README.md)                                         |

## Fonctionnement

- `common/resources/aucoin-design-system/` est copié depuis `node_modules` par `pnpm install` (jamais commité). Seul le
  sélecteur du mode sombre y est remplacé par celui de Keycloak.
- `common/resources/css/patternfly.css` reporte les variables du design system sur celles de PatternFly 5. Les messages
  reprennent `ads-callout` (fond teinté, bordure, texte assorti), les champs et boutons `ads-input` et `ads-button`.
  Dans les consoles, menus, fenêtres, étiquettes, interrupteurs, bulles, infobulles et onglets reprennent `ads-menu`,
  `ads-dialog`, `ads-tag`, `ads-switch`, `ads-popover`, `ads-tooltip` et `ads-tab-group`. Les étiquettes violettes, cyan
  et dorées gardent les couleurs de PatternFly : le design system n'a pas d'état équivalent. Les titres y prennent les
  graisses du design system, mais gardent la taille de PatternFly. Les cases à cocher, les lignes de menu et la largeur
  des fenêtres gardent aussi les mesures de PatternFly. Un menu d'actions n'a pas les 220 px minimum d'`ads-menu` :
  Keycloak ne le replace pas, il sortirait de l'écran.
- `login/resources/css/login.css` règle la page de connexion : un bandeau à la couleur de l'application, puis une
  colonne centrée à même la page, sans carte ni ombre. Champs et boutons ont la hauteur minimale de cible du design
  system (`--size-touch-minimum`, 48 px).
- Le choix d'une méthode de connexion reprend `ads-tile`, celui d'une application d'authentification `ads-radio`
  (`appearance="button"`). Au retrait de `select-authenticator.ftl`, la tuile est à reporter sur les classes
  `kcSelectAuthList*` de Keycloak.
- `login/brand.ftl` compose le bandeau, à l'aspect d'`ads-navbar` (`appearance="solid"`) : logo, nom et description du
  client, nom du realm. Sans nom de client, le nom du realm suit le logo. Le logo est d'une seule couleur, blanc en
  clair, encre en sombre ; un lecteur d'écran le lit « Aucoin », sauf si ce nom est déjà écrit dans le bandeau.
- L'icône de l'onglet est le logo Aucoin, à la version du mode du système (`favicons.*` de `login/theme.properties`). Un
  navigateur l'affiche à 16 px, sous les 20 px que demande le design system : il n'en existe pas de petite version.
- L'accueil et le pied de page reprennent les styles de texte d'`ads-page-title` et d'`ads-footer`.
- `common/resources/css/console.css` règle ce que les consoles fixent elles-mêmes : écran de chargement, fond de page,
  barre du haut sarcelle et menu latéral sur le fond des panneaux. La page courante s'y distingue par sa couleur, sa
  graisse et un trait, comme dans `ads-nav-item`. Le logo de la barre passe à sa version encre en mode sombre.
- `admin/resources/css/admin.css` règle ce qui n'existe que dans la console d'administration : logo de l'accueil d'un
  realm, éditeur de code, recherche d'évènements et schéma d'un flux d'authentification.

## Réglage du realm

_Realm settings_ > _Themes_ : _Login theme_, _Account theme_, _Admin theme_ et _Email theme_ `aucoin`. La console
d'administration suit le thème du realm d'où l'on se connecte, en général `master`. Le mode sombre suit le système ;
_Dark mode_ désactivé, la page reste en clair. Le nom affiché est le _Display name_ du realm.

## Textes et couleur par client

Chaque clé se surcharge pour un client sous le nom `<clé>.<clientId>` (par exemple `aucoinLoginBrand.registry`) : voir
les règles de saisie et les champs du client dans [`shared`](../shared/README.md).

| Clé                      | Rôle                                                                                                          |
| ------------------------ | ------------------------------------------------------------------------------------------------------------- |
| `aucoinLoginBrand`       | Couleur de l'application : `teal` (défaut), `blue`, `indigo` ou `terracotta` ; même valeur dans chaque langue |
| `aucoinLoginEyebrow`     | Eyebrow de l'accueil                                                                                          |
| `aucoinLoginTitle`       | Titre de l'accueil                                                                                            |
| `aucoinLoginLead`        | Sous-titre ; une surcharge peut citer le nom du realm avec `{0}`                                              |
| `aucoinLoginLegal`       | Mention légale, `{0}` conditions d'utilisation, `{1}` confidentialité                                         |
| `aucoinLoginLegalTerms`  | Mention légale avec les seules conditions d'utilisation                                                       |
| `aucoinLoginLegalPolicy` | Mention légale avec la seule politique de confidentialité                                                     |
| `aucoinLoginSupport`     | Texte du lien support                                                                                         |
| `aucoinSupportUrl`       | URL du support, par défaut une issue de ce dépôt ; une valeur hors `https://` masque le lien                  |

La couleur s'applique au bandeau, au bouton principal, aux liens et aux éléments actifs
([ADR-009](../../docs/adr/009-couleur-par-application.md)). Une valeur inconnue donne la sarcelle. Firefox avant la
version 146 ne connaît pas `@scope`, dont le design system se sert : toutes les applications y sont en sarcelle.

| Contraste, clair / sombre                            | `teal`          | `blue`          | `indigo`         | `terracotta`    |
| ---------------------------------------------------- | --------------- | --------------- | ---------------- | --------------- |
| Bandeau, bouton principal, lien sur la page          | 6,92:1 / 8,81:1 | 8,39:1 / 8,85:1 | 8,73:1 / 7,96:1  | 6,73:1 / 8,36:1 |
| Bouton principal au survol                           | 8,45:1 / 9,03:1 | 9,98:1 / 9,06:1 | 10,40:1 / 8,31:1 | 8,26:1 / 8,67:1 |
| Bouton principal à l'appui                           | 6,19:1 / 5,78:1 | 7,36:1 / 5,79:1 | 7,72:1 / 5,28:1  | 5,99:1 / 5,49:1 |
| Titre d'une méthode à l'appui, message d'information | 5,97:1 / 6,21:1 | 7,13:1 / 6,24:1 | 7,44:1 / 5,78:1  | 5,80:1 / 6,06:1 |
| Bordure d'une méthode, au survol                     | 3,17:1 / 3,52:1 | 3,48:1 / 3,51:1 | 3,53:1 / 3,27:1  | 3,08:1 / 3,34:1 |

Le bandeau n'a aucun élément au clavier : l'anneau de focus ne s'y lirait pas (moins de 1,6:1).

## Consoles

Elles sont toujours en sarcelle : la couleur par client ne vaut que pour la connexion. Aucune page n'est réécrite.

À vérifier à chaque montée de Keycloak, car rien ne garantit ces noms : les classes `kc-dropdown-panel*`,
`keycloak__dashboard_icon`, `keycloak_help-header-switch` (Keycloak y peint la pastille de la couleur de l'icône),
`keycloak__authentication__*_node` et `react-flow__*`, les variables de l'éditeur de code (`w-tc-editor`) et la
structure des onglets.

## Emails

Le gabarit et son fonctionnement sont dans [`shared`](../shared/README.md). Les emails sont toujours en sarcelle.

- Les valeurs du design system sont recopiées dans `email/theme.properties`, au nom de leur jeton
  ([ADR-005](../../docs/adr/005-couleurs-en-dur-dans-les-emails.md)) : à chaque montée, les comparer à `tokens.css` et
  `dark.css`. `aucoinButtonPadding` est calculé : en hauteur, pour un bouton de 48 px (`--size-touch-minimum`) ; sur les
  côtés, une fois la taille du texte, comme `ads-button`.
- Un email n'embarque aucune police : Inter ne s'affiche que si elle est installée sur l'appareil, sinon une police
  courante la remplace.
- `email/resources/img/logo.png` est copié d'`@laucoin/aucoin-design-tokens` par `pnpm install` (jamais commité).
- L'en-tête garde en sombre sa sarcelle du mode clair et son logo blanc : une messagerie ne change pas d'image de façon
  fiable, et le logo blanc ne se lirait pas sur la sarcelle du mode sombre (2,07:1).
- Le logo n'a pas de texte de remplacement quand le nom du realm contient déjà « Aucoin ».

## Contrastes

Calculés sur les valeurs du design system 1.5.0. Lien, bouton et éléments actifs y sont en sarcelle ; les autres
couleurs sont dans le tableau par client.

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
| Titre d'une méthode de connexion        | 6,92:1  | 8,81:1  | 4,5:1   |
| Titre d'une méthode, à l'appui          | 5,97:1  | 6,21:1  | 4,5:1   |
| Description d'une méthode               | 7,29:1  | 8,82:1  | 4,5:1   |
| Description d'une méthode, à l'appui    | 6,29:1  | 6,22:1  | 4,5:1   |
| Application d'authentification choisie  | 6,92:1  | 8,81:1  | 4,5:1   |
| Bordure d'une application non choisie   | 3,66:1  | 7,43:1  | 3:1     |
| Bordure d'une méthode de connexion      | 3,29:1  | 3,33:1  | 3:1     |
| Bordure d'une méthode, au survol        | 3,17:1  | 3,52:1  | 3:1     |

Consoles :

| Où                                           | Clair   | Sombre  | Minimum |
| -------------------------------------------- | ------- | ------- | ------- |
| Barre du haut : texte, logo, anneau de focus | 6,92:1  | 8,81:1  | 4,5:1   |
| Menu utilisateur, au survol et à l'appui     | 4,92:1  | 6,43:1  | 4,5:1   |
| Menu latéral                                 | 15,10:1 | 14,13:1 | 4,5:1   |
| Menu latéral, au survol et à l'appui         | 14,25:1 | 10,99:1 | 4,5:1   |
| Page courante : texte et trait               | 5,97:1  | 6,21:1  | 4,5:1   |
| Anneau de focus dans le menu latéral         | 5,17:1  | 8,47:1  | 3:1     |
| Anneau de focus sur la page courante         | 4,88:1  | 6,59:1  | 3:1     |
| Bouton de suppression                        | 8,15:1  | 7,63:1  | 4,5:1   |
| Bouton de suppression au survol              | 9,77:1  | 8,04:1  | 4,5:1   |
| Bouton de suppression à l'appui              | 7,23:1  | 5,07:1  | 4,5:1   |
| Texte d'une fenêtre                          | 16,52:1 | 15,59:1 | 4,5:1   |
| Étiquette bleue                              | 5,97:1  | 6,21:1  | 4,5:1   |
| Étiquette verte                              | 7,92:1  | 8,15:1  | 4,5:1   |
| Bordure d'un menu à choix                    | 3,66:1  | 7,43:1  | 3:1     |
| Étiquette neutre                             | 15,10:1 | 14,13:1 | 4,5:1   |
| Étiquette orange                             | 7,68:1  | 9,46:1  | 4,5:1   |
| Étiquette rouge                              | 8,86:1  | 7,25:1  | 4,5:1   |
| Onglet courant                               | 6,92:1  | 8,81:1  | 4,5:1   |
| Onglet survolé                               | 15,10:1 | 14,13:1 | 4,5:1   |
| Titre de groupe du menu latéral              | 6,67:1  | 8,00:1  | 4,5:1   |
| Bandeau d'avertissement                      | 5,93:1  | 10,86:1 | 4,5:1   |
| Contour d'un champ de recherche              | 3,66:1  | 7,43:1  | 3:1     |
| Interrupteur arrêté, et son rond             | 3,66:1  | 7,43:1  | 3:1     |
| Interrupteur arrêté, sur un panneau          | 3,35:1  | 6,73:1  | 3:1     |
| Interrupteur en marche, et son rond          | 6,92:1  | 8,81:1  | 3:1     |
| Schéma d'un flux : texte d'une étape         | 16,52:1 | 15,59:1 | 4,5:1   |
| Schéma d'un flux : bordure d'une étape       | 3,66:1  | 7,43:1  | 3:1     |
| Schéma d'un flux : anneau de focus           | 5,66:1  | 9,34:1  | 3:1     |
| Anneau de focus de l'éditeur de code         | 5,17:1  | 8,47:1  | 3:1     |

Emails :

| Où                            | Clair   | Sombre  | Minimum |
| ----------------------------- | ------- | ------- | ------- |
| Message                       | 16,52:1 | 15,59:1 | 4,5:1   |
| Mention d'envoi automatique   | 7,29:1  | 8,82:1  | 4,5:1   |
| Bouton, adresse du lien       | 6,92:1  | 8,81:1  | 4,5:1   |
| Nom du realm et logo, en-tête | 6,92:1  | 6,92:1  | 4,5:1   |

L'anneau de focus du bouton principal est détaché du bouton (`--focus-ring-offset`) : il se lit sur la page.

## Valeurs absentes de la source

| Valeur                          | Usage                                                                                            |
| ------------------------------- | ------------------------------------------------------------------------------------------------ |
| `'Segoe UI', Arial, sans-serif` | Polices des emails quand Inter est absente                                                       |
| `900`                           | Graisse de Font Awesome, police d'icônes de Keycloak, pour l'icône d'erreur                      |
| `15%`                           | Part du texte mêlée au fond du menu utilisateur, au survol et à l'appui, recopiée d'`ads-navbar` |

## Écarts hérités de Keycloak

| Où                                                                                                       | Critère WCAG 2.2 | Issue Keycloak       |
| -------------------------------------------------------------------------------------------------------- | ---------------- | -------------------- |
| Erreur sous un champ : annoncée et placée sous lui, mais sans lien dans le code (`aria-describedby`)     | 1.3.1            | À ouvrir             |
| Application d'authentification sans nom, affichée « unnamed »                                            | 3.1.2            | Corrigé après 26.8.3 |
| Codes de secours : « Warning alert », lu en anglais par un lecteur d'écran                               | 3.1.2            | À ouvrir             |
| Texte de chargement des consoles, en anglais et sans clé                                                 | 3.1.2            | À ouvrir             |
| Logo de la barre du haut, lu « Logo » : le texte est écrit dans la console                               | 1.1.1            | À ouvrir             |
| Logo de l'accueil d'un realm, lu « Keycloak icon » : le texte est écrit dans la console d'administration | 1.1.1            | À ouvrir             |
