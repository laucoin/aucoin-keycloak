# Thème sgdf

Thème natif Keycloak aux couleurs et polices de [sgdf-ui](https://gitlab.com/sgdf/projets-benevoles/sgdf-ui), sans
composant sgdf-ui : ce sont des web components en JavaScript, et le titre `h1` de la page doit rester dans le DOM de
Keycloak. L'eyebrow, le titre et le sous-titre de l'accueil reprennent en CSS les jetons du composant `sgdf-page-title`
(couleur, taille, graisse), sans son espacement de lettres ni ses interlignes.

| Élément         | Valeur                                                                                                                                                                                                                |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Source          | `@sgdf/ui` 2.5.0 (registre npm GitLab) : `fonts.css`, `tokens.css`, polices                                                                                                                                           |
| Base Keycloak   | 26.8.2                                                                                                                                                                                                                |
| Types           | `login` et `admin` (héritent de `keycloak.v2`), `account` (de `keycloak.v3`), `email` (de `base`)                                                                                                                     |
| Pages réécrites | `login/template.ftl`, `login/footer.ftl`, `login/select-authenticator.ftl`, `login/login-otp.ftl`, `login/login-reset-otp.ftl`, `login/select-organization.ftl`, `email/html/template.ftl`, copiés de Keycloak 26.8.2 |

## Fonctionnement

- `common/resources/sgdf-ui/` est copié depuis `node_modules` par `pnpm install` (jamais commité). Le logo SGDF n'y est
  qu'un symbole de sprite : `icons/logo.svg` en est extrait, tracés inchangés, pour la propriété `logo` des consoles.
- `common/resources/css/patternfly.css` reporte les variables `--sgdf-*` sur celles de PatternFly 5, en clair comme en
  sombre : les jetons de sgdf-ui suivent d'eux-mêmes le mode du système.
- `login/resources/css/login.css` règle ce que la page de connexion de Keycloak expose en plus. À toutes les largeurs,
  le formulaire est posé à même la page comme dans Registry : ni carte, ni ombre, ni bandeau, une colonne centrée. Les
  écarts entre blocs et entre boutons, que Keycloak n'applique qu'à partir de 768 px, valent aussi sur mobile.
- Quatre pages de connexion sont réécrites pour le clavier et les lecteurs d'écran, sans équivalent en propriété, CSS ou
  message : choix d'une méthode (`select-authenticator.ftl`, bouton natif), choix de l'application d'authentification
  (`login-otp.ftl` et `login-reset-otp.ftl`, boutons radio natifs) et choix d'une organisation
  (`select-organization.ftl`, titre de page). Les trois premières sont déjà corrigées dans la branche principale de
  Keycloak (pas en 26.8.3) : elles sont à retirer à la montée qui apporte cette correction ; la dernière attend une
  issue.
- `login/template.ftl` et `login/footer.ftl` ajoutent l'en-tête (logo SGDF, nom et description du client, nom du realm),
  l'accueil des pages `login` et `login-username` (eyebrow, titre, sous-titre) et le pied de page (mention légale, lien
  support). Les autres pages gardent leur titre Keycloak.
- `common/resources/css/console.css` règle ce que les consoles de compte et d'administration fixent elles-mêmes : écran
  de chargement (couleurs écrites dans leur `index.ftl`), fond de page, barre du haut et barre latérale au bleu de
  navigation de sgdf-ui. Survol et élément courant de la barre latérale reprennent `sgdf-sidebar` (texte mêlé à 14 % et
  20 % au fond, coins arrondis, sans barre ni séparateur). Les 20 % servent aussi au fond du badge du realm courant et
  aux bords du menu utilisateur. Ces deux barres gardent les mêmes couleurs en clair et en sombre, anneau de focus
  compris ; seul un menu ouvert depuis la barre du haut suit le mode de la page. Le logo est peint en `--sgdf-nav-text`
  par-dessus l'image de Keycloak, qui ignore `currentColor`.
- `common/resources/css/patternfly.css` donne aux fenêtres, menus, bulles d'aide, infobulles, onglets horizontaux et
  étiquettes des consoles l'aspect de `sgdf-dialog`, `sgdf-menu`, `sgdf-popover`, `sgdf-tooltip`, `sgdf-tab-group` et
  `sgdf-tag`. Deux valeurs n'y ont pas de jeton : le voile derrière une fenêtre (55 %) et l'interlettrage des étiquettes
  (`0.02em`). Les étiquettes violettes, cyan et dorées gardent les couleurs de PatternFly : sgdf-ui n'a pas d'état
  équivalent.
- Le choix d'une méthode de connexion reprend la carte de `sgdf-tile`. La taille (`3.5rem`) et la teinte (12 %) du carré
  de l'icône, ainsi que les interlignes (`1.5` et `1`), n'ont pas de jeton : ils sont recopiés du composant. Au retrait
  de `select-authenticator.ftl`, cette carte est à reporter sur les classes `kcSelectAuthList*` de Keycloak. Jusqu'à 360
  px de large, ses marges passent à `--sgdf-spacing-medium`, sans quoi « Application d'authentification » serait coupé.
- Le choix d'une application d'authentification reprend les pastilles de `sgdf-radio-group` (`appearance="button"`) : il
  n'y en a qu'une à retenir, et un nom long, saisi par l'utilisateur, passe à la ligne. La coche est le dessin inscrit
  dans `sgdf-radio`, à recopier si une montée de sgdf-ui le change. Les pastilles ont la hauteur des champs de Keycloak.

## Textes par client

Chaque clé ci-dessous se surcharge pour un client dans _Realm settings_ > _Localization_ > _Realm overrides_, sous le
nom `<clé>.<clientId>` (par exemple `sgdfLoginLead.registry`) ; sans surcharge, la clé du thème s'applique.

- Saisir la surcharge dans chaque langue du realm : une langue oubliée garde le texte du thème.
- Doubler chaque apostrophe (`d''ensemble`) : une apostrophe simple disparaît à l'affichage.
- Pas d'accolade hors de `{0}` et `{1}` : Keycloak ne sait plus lire le texte et la page de connexion du client répond
  par une erreur. Ouvrir la page après chaque surcharge.
- Un client dont l'identifiant contient une apostrophe ou une accolade garde les textes du thème.
- Le nom, la description et les liens d'un client s'affichent avant la connexion : ne confier la création de clients
  qu'à des personnes de confiance, et laisser fermé l'enregistrement anonyme (_Clients_ > _Client registration_).

| Clé                    | Rôle                                                                                                                                     |
| ---------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `sgdfLoginBrand`       | Marque du client, voir « Marque par client » ; même valeur dans chaque langue                                                            |
| `sgdfLoginEyebrow`     | Eyebrow de l'accueil                                                                                                                     |
| `sgdfLoginTitle`       | Titre de l'accueil                                                                                                                       |
| `sgdfLoginLead`        | Sous-titre ; une surcharge peut citer le nom du realm avec `{0}`                                                                         |
| `sgdfLoginLegal`       | Mention légale, `{0}` conditions d'utilisation, `{1}` confidentialité                                                                    |
| `sgdfLoginLegalTerms`  | Mention légale avec les seules conditions d'utilisation                                                                                  |
| `sgdfLoginLegalPolicy` | Mention légale avec la seule politique de confidentialité                                                                                |
| `sgdfLoginSupport`     | Texte du lien support                                                                                                                    |
| `sgdfSupportUrl`       | URL du support, par défaut une issue de ce dépôt ; une surcharge se saisit dans chaque langue, une valeur hors `https://` masque le lien |
| `sgdfLoginHeroCaption` | Accroche au-dessus de la citation, sur grand écran                                                                                       |
| `sgdfLoginHeroQuote`   | Citation sur la photo, sur grand écran ; vide par défaut, rien ne s'affiche alors                                                        |

La photo d'un client se déclare dans `login/theme.properties` : `sgdfPhoto.<clientId>=img/<fichier>`, le fichier dans
`login/resources/img/`. Sans elle, `sgdfPhoto` donne celle de Registry (`img/login-hero.webp`). Toute nouvelle photo
demande de mesurer le contraste de l'accroche et de la citation dessus (4,5:1 au moins) et de le donner dans la PR.

Photo de Registry : « Registry, Copyright 2024-2026 Luc Aucoin », sous licence Apache 2.0,
[gitlab.com/sgdf/projets-benevoles/registry](https://gitlab.com/sgdf/projets-benevoles/registry).

### Marque par client

`sgdfLoginBrand.<clientId>` colore le bouton principal et le voile de la photo
([ADR-006](../../docs/adr/006-marque-sur-la-page-de-connexion.md)). Liens, textes et bordures restent bleus. Valeur
absente ou inconnue : bleu institutionnel.

| Marque                    | Texte sur le bouton        | Au survol, clair / sombre | Bouton sur la page, clair / sombre | Accroche / citation sur la photo |
| ------------------------- | -------------------------- | ------------------------- | ---------------------------------- | -------------------------------- |
| `institutionnel` (défaut) | 11,91:1, 18,42:1 en sombre | 13,53:1 / 18,42:1         | 11,91:1 / 18,42:1                  | 4,77:1 / 5,78:1                  |
| `farfadets`               | 5,22:1                     | 6,52:1 / 6,78:1           | 2,28:1 / 8,08:1                    | 4,64:1 / 5,31:1                  |
| `louveteaux-jeannettes`   | 4,82:1                     | 5,95:1 / 6,22:1           | 2,47:1 / 7,46:1                    | 4,77:1 / 5,46:1                  |
| `scouts-guides`           | 4,90:1                     | 7,57:1 / 8,29:1           | 4,90:1 / 3,76:1                    | 5,28:1 / 6,06:1                  |
| `pionniers-caravelles`    | 4,77:1                     | 7,43:1 / 8,11:1           | 4,77:1 / 3,86:1                    | 5,33:1 / 6,11:1                  |
| `compagnons`              | 5,94:1                     | 8,86:1 / 9,50:1           | 5,94:1 / 3,10:1                    | 5,35:1 / 6,14:1                  |
| `audace`                  | 4,74:1                     | 7,40:1 / 8,06:1           | 4,43:1 / 4,16:1                    | 5,07:1 / 5,82:1                  |

- Accroche et citation : minimum mesuré sur la photo de Registry, de 1024 × 600 à 2560 × 1440 px.
- Bouton sur la page sous 3:1 (`farfadets`, `louveteaux-jeannettes`) : son texte suffit à le reconnaître, WCAG 1.4.11
  n'impose alors rien au fond.
- Absents de sgdf-ui : le survol mêlé de blanc de `farfadets`, `louveteaux-jeannettes` et `audace` (le mélange de noir
  de `sgdf-button` y descend vers 3:1) et le voile des six marques, 20 % de marque dans du noir.

### Champs natifs de Keycloak

| Affiché                                          | Champ                            | Si le champ est vide   |
| ------------------------------------------------ | -------------------------------- | ---------------------- |
| Nom de l'application                             | _Name_ du client                 | Ni nom ni description  |
| Description                                      | _Description_ du client          | Le nom seul            |
| Lien vers les conditions d'utilisation           | _Terms of service URL_ du client | Lien masqué            |
| Lien vers la politique de confidentialité        | _Policy URL_ du client           | Lien masqué            |
| Nom de l'organisation, commun à tous les clients | _Display name_ du realm          | Nom technique du realm |

Une URL qui n'est pas en `http://` ou `https://` compte comme vide. Sans aucune des deux URL, toute la mention légale
est masquée.

### Exemple : Registry

1. Client `registry`, onglet _Settings_ : _Name_ `Registry`, _Description_ `Gestion des présences par projet`.
2. Même client, _Terms of service URL_ et _Policy URL_ : les adresses des deux pages de Registry.
3. _Realm settings_ > _Localization_ > _Realm overrides_, en français puis en anglais :

| Clé                           | Français                                       | Anglais                               |
| ----------------------------- | ---------------------------------------------- | ------------------------------------- |
| `sgdfLoginHeroQuote.registry` | `« Avoir une vue d''ensemble des présences. »` | `“Having an overview of attendance.”` |

## Valeurs reprises de Registry

Absentes de sgdf-ui, reprises de la page de connexion de Registry (`frontend/src/app/pages/login/`) :

| Valeur                                                                                                             | Usage                                           |
| ------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------- |
| `64rem`                                                                                                            | Largeur à partir de laquelle la photo s'affiche |
| `22.5rem`                                                                                                          | Largeur de la colonne du formulaire             |
| `32.5rem`, interligne `1.25`                                                                                       | Largeur et interligne de la citation            |
| `0.1em`                                                                                                            | Espacement des lettres de l'accroche            |
| Dégradé `160deg`, bleu institutionnel mêlé à 40 % de noir                                                          | Fond sous la photo                              |
| Voile : halo blanc 10 % à `20% 15%` sur `40%`, dégradé vers le haut 88 % / 45 % / transparent à `0%`, `28%`, `55%` | Lisibilité du texte sur la photo                |

Contraste minimal mesuré sur la photo de Registry : 4,77:1 pour l'accroche, 5,78:1 pour la citation (texte blanc).

## Emails

Le gabarit commun `email/html/template.ftl` habille les 18 emails HTML de Keycloak : logo et nom du realm, message, lien
d'action en bouton (aspect de `sgdf-button`), adresse du lien en toutes lettres, mention d'envoi automatique. La version
texte reste celle de Keycloak.

- À activer dans _Realm settings_ > _Themes_ > _Email theme_. Le nom affiché est le _Display name_ du realm.
- Les valeurs de sgdf-ui sont recopiées dans `email/theme.properties`, au nom de leur jeton
  ([ADR-005](../../docs/adr/005-couleurs-en-dur-dans-les-emails.md)) ; `sgdfButtonPadding` et `sgdfButtonLineHeight`
  viennent du CSS de `sgdf-button` (bouton de 40 px de haut). À chaque montée de sgdf-ui, les comparer à `tokens.css` et
  à ce composant, et refaire `email/resources/img/logo.png` si `icons/logo.svg` a changé : même tracé en blanc, fond
  transparent, 148 × 96 px.
- Absents de sgdf-ui : la largeur de 600 px, courante pour un email, et la taille du logo (62 × 40 px).
- Le logo est servi par Keycloak : il ne s'affiche que si la messagerie peut joindre son adresse publique. Un email
  envoyé hors de toute requête n'a pas de logo, Keycloak ne connaissant alors pas son adresse.
- `emailUpdateConfirmationBodyHtml` est repris de Keycloak avec un libellé à la place de l'adresse brute. Les cinq clés
  `accountNotification…` de `messages_fr.properties` manquent à Keycloak : les retirer quand il les fournit.
- Tout lien d'un message personnalisé de workflow devient lui aussi un bouton.

## Réglage du realm

Laisser le mode sombre autorisé (_Realm settings_ > _Themes_ > _Dark mode_). Désactivé, PatternFly resterait clair quand
sgdf-ui passe en sombre avec le système.

## Écarts assumés par sgdf-ui

Repris tels quels ([ADR-004](../../docs/adr/004-source-visuelle-non-denaturee.md)). Décision 1 de l'ADR 3 de sgdf-ui («
Couleurs, tokens et thèmes ») : « Les couleurs de la charte ne sont pas modifiées […] Un écart de contraste est
documenté, chiffré et testé, pas corrigé dans le composant ». Le lien (`--sgdf-color-link`) et les couleurs d'état sont
des couleurs de la charte que sgdf-ui garde identiques dans les deux modes. Le gris des textes secondaires
(`--sgdf-color-text-light`) est repris sur les fonds de survol et d'appui de `sgdf-tile`.

| Où                                                | Mode     | Contraste                                                                  | Critère WCAG 2.2 |
| ------------------------------------------------- | -------- | -------------------------------------------------------------------------- | ---------------- |
| Message d'erreur sous un champ                    | sombre   | 3,86:1                                                                     | 1.4.3            |
| Lien (`--sgdf-color-link`)                        | sombre   | 3,76:1, 3,45:1 dans un tableau                                             | 1.4.3            |
| Titre d'une méthode de connexion (`sgdf-tile`)    | sombre   | 3,76:1, 3,37:1 au survol, 2,70:1 à l'appui                                 | 1.4.3            |
| Titre d'une méthode de connexion                  | clair    | 4,45:1 au survol, 3,95:1 à l'appui                                         | 1.4.3            |
| Description d'une méthode de connexion            | les deux | 4,39:1 au survol en clair ; à l'appui, 3,90:1 en clair et 3,92:1 en sombre | 1.4.3            |
| Astérisque d'un champ obligatoire                 | sombre   | 3,86:1                                                                     | 1.4.3            |
| Étiquette bleue                                   | les deux | 4,27:1 en clair, 3,13:1 en sombre                                          | 1.4.3            |
| Étiquette verte                                   | sombre   | 2,66:1                                                                     | 1.4.3            |
| Étiquette orange                                  | clair    | 2,25:1                                                                     | 1.4.3            |
| Étiquette rouge                                   | les deux | 4,14:1 en clair, 3,24:1 en sombre                                          | 1.4.3            |
| Étiquette neutre                                  | les deux | 4,39:1 en clair, 4,45:1 en sombre                                          | 1.4.3            |
| Eyebrow de l'accueil (`--sgdf-color-success`)     | sombre   | 3,10:1                                                                     | 1.4.3            |
| Icône d'une alerte d'avertissement                | clair    | 2,47:1                                                                     | 1.4.11           |
| Page courante dans la barre latérale des consoles | les deux | 1,79:1                                                                     | 1.4.11, 1.4.1    |

La page courante de la barre latérale ne se distingue que par son fond, comme dans `sgdf-sidebar` et `sgdf-nav-item`
(texte de navigation mêlé à 20 % au fond, sans barre ni graisse). Son texte garde 6,64:1 et Keycloak l'annonce aux
lecteurs d'écran (`aria-current`).

## Écarts hérités de Keycloak

| Où                                                            | Critère WCAG 2.2 | Issue Keycloak       |
| ------------------------------------------------------------- | ---------------- | -------------------- |
| Application d'authentification sans nom, affichée « unnamed » | 3.1.2            | Corrigé après 26.8.3 |
| Texte de chargement des consoles, en anglais et sans clé      | 3.1.2            | À ouvrir             |
