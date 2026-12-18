# Thème shared

Pages de connexion communes aux thèmes [`aucoin`](../aucoin/README.md) et [`sgdf`](../sgdf/README.md), qui en héritent.
Il ne porte ni couleur ni message. Keycloak ne le propose pas dans la console d'administration (`abstract=true`).

Quatre pages sont réécrites pour le clavier et les lecteurs d'écran, sans équivalent en propriété, CSS ou message. Elles
sont copiées de Keycloak 26.8.2, identiques en 26.8.3.

| Page                             | Thème d'origine | Ce qui change                                         | À retirer                                         |
| -------------------------------- | --------------- | ----------------------------------------------------- | ------------------------------------------------- |
| `login/select-authenticator.ftl` | `keycloak.v2`   | Méthode de connexion : bouton natif                   | À la montée qui apporte la correction de Keycloak |
| `login/login-otp.ftl`            | `keycloak.v2`   | Application d'authentification : boutons radio natifs | À la montée qui apporte la correction de Keycloak |
| `login/login-reset-otp.ftl`      | `base`          | Application à réinitialiser : boutons radio natifs    | À la montée qui apporte la correction de Keycloak |
| `login/select-organization.ftl`  | `base`          | Choix d'une organisation : titre de page              | Attend une issue Keycloak                         |

Les trois premières sont déjà corrigées dans la branche principale de Keycloak, pas en 26.8.3. Chaque thème habille ces
pages dans son `login.css` : les classes `method-tile*` sont à garder dans les deux.
