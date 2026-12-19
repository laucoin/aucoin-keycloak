# Thème shared

Pages de connexion et gabarit d'email communs aux thèmes [`aucoin`](../aucoin/README.md) et [`sgdf`](../sgdf/README.md),
qui en héritent. Il ne porte ni couleur ni texte propre à un thème. Keycloak ne le propose pas dans la console
d'administration (`abstract=true`).

Six pages de connexion sont réécrites, sans équivalent en propriété, CSS ou message : le gabarit et le pied de page,
pour les textes et les liens par client ; quatre pages de choix, pour le clavier et les lecteurs d'écran. Elles sont
copiées de Keycloak 26.8.2, identiques en 26.8.3.

| Page                             | Thème d'origine | Ce qui change                                                                                            | À retirer                                         |
| -------------------------------- | --------------- | -------------------------------------------------------------------------------------------------------- | ------------------------------------------------- |
| `login/select-authenticator.ftl` | `keycloak.v2`   | Méthode de connexion : bouton natif                                                                      | À la montée qui apporte la correction de Keycloak |
| `login/login-otp.ftl`            | `keycloak.v2`   | Application d'authentification : boutons radio natifs                                                    | À la montée qui apporte la correction de Keycloak |
| `login/login-reset-otp.ftl`      | `base`          | Application à réinitialiser : boutons radio natifs                                                       | À la montée qui apporte la correction de Keycloak |
| `login/select-organization.ftl`  | `base`          | Choix d'une organisation : titre de page                                                                 | Attend une issue Keycloak                         |
| `login/template.ftl`             | `keycloak.v2`   | En-tête du thème, couleur du client, accueil de `login` et `login-username` (eyebrow, titre, sous-titre) | Jamais                                            |
| `login/footer.ftl`               | `keycloak.v2`   | Mention légale et lien support                                                                           | Jamais                                            |

Trois pages de choix (`select-authenticator.ftl`, `login-otp.ftl`, `login-reset-otp.ftl`) sont déjà corrigées dans la
branche principale de Keycloak, pas en 26.8.3. Chaque thème habille ces pages dans son `login.css` : les classes
`method-tile*` sont à garder dans les deux.

## Ce que chaque thème fournit

| Élément                                              | Rôle                                                                                |
| ---------------------------------------------------- | ----------------------------------------------------------------------------------- |
| `messagePrefix`, dans `login/theme.properties`       | Préfixe des clés de message du thème : `sgdf` donne `sgdfLoginTitle`                |
| `loginBrandAttribute`, dans `login/theme.properties` | Attribut de la page qui reçoit la couleur du client                                 |
| `login/brand.ftl`                                    | Deux macros : `header`, l'en-tête ; `hero`, ce qui suit le formulaire, vide si rien |
| `login/messages/`                                    | Les textes, en français et en anglais                                               |
| `login.css`                                          | L'aspect de `method-tile*`, `login-title*` et `login-footer`                        |

## Textes par client

Une clé du thème se surcharge pour un client dans _Realm settings_ > _Localization_ > _Realm overrides_, sous le nom
`<clé>.<clientId>`. Les clés sont dans le README de chaque thème.

- Saisir la surcharge dans chaque langue du realm : dans une langue oubliée, Keycloak affiche celle de la langue par
  défaut du realm ou celle de l'anglais si elle existe, sinon le texte du thème.
- Doubler chaque apostrophe (`d''ensemble`) : une apostrophe simple disparaît à l'affichage.
- Pas d'accolade hors de `{0}` et `{1}` : Keycloak ne sait plus lire le texte et la page de connexion du client répond
  par une erreur. Ouvrir la page après chaque surcharge.
- Un client dont l'identifiant contient une apostrophe ou une accolade garde les textes du thème.
- Le nom, la description et les liens d'un client s'affichent avant la connexion : ne confier la création de clients
  qu'à des personnes de confiance, et laisser fermé l'enregistrement anonyme (_Clients_ > _Client registration_).

## Champs natifs de Keycloak

| Affiché                                          | Champ                            | Si le champ est vide   |
| ------------------------------------------------ | -------------------------------- | ---------------------- |
| Nom de l'application                             | _Name_ du client                 | Ni nom ni description  |
| Description                                      | _Description_ du client          | Le nom seul            |
| Lien vers les conditions d'utilisation           | _Terms of service URL_ du client | Lien masqué            |
| Lien vers la politique de confidentialité        | _Policy URL_ du client           | Lien masqué            |
| Nom de l'organisation, commun à tous les clients | _Display name_ du realm          | Nom technique du realm |

Une URL qui n'est pas en `http://` ou `https://` compte comme vide. Sans aucune des deux URL, toute la mention légale
est masquée.

## Emails

Le gabarit `email/html/template.ftl` habille les 18 emails HTML de Keycloak : logo et nom du realm, message, lien
d'action en bouton, adresse du lien en toutes lettres, mention d'envoi automatique. La version texte reste celle de
Keycloak. Il est copié du gabarit du thème `base` de Keycloak 26.8.2, identique en 26.8.3, et ne sera jamais retiré.

- Chaque thème fournit, dans son type `email` : `messagePrefix` et les valeurs de sa source (`theme.properties`),
  `html/brand.ftl` qui donne à chacune son rôle dans le gabarit, `resources/img/logo.png`, et les clés
  `<préfixe>EmailLinkHelp` et `<préfixe>EmailFooter`.
- Le logo est servi par Keycloak : il ne s'affiche que si la messagerie peut joindre son adresse publique. Un email
  envoyé hors de toute requête n'a pas de logo, Keycloak ne connaissant alors pas son adresse.
- `emailUpdateConfirmationBodyHtml` est repris de Keycloak avec un libellé à la place de l'adresse brute. Les cinq clés
  `accountNotification…` de `messages_fr.properties` manquent à Keycloak : les retirer quand il les fournit.
- Tout lien d'un message personnalisé devient lui aussi un bouton.
- Une messagerie qui ignore les styles affiche un lien simple à la place du bouton.
- La largeur de 600 px, courante pour un email, n'existe dans aucune des deux sources.
