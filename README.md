# Aucoin Keycloak

[![Keycloak](https://img.shields.io/badge/Keycloak-4D4D4D?logo=keycloak&logoColor=white)](https://www.keycloak.org)

## Ce dépôt 📖

Thèmes Keycloak complets (login, email, account, admin). Un thème prend ses valeurs visuelles d'une source externe
épinglée sur un tag ; il ne définit ni couleur, ni typographie, ni composant.

Les thèmes sont des thèmes natifs Keycloak ([ADR-002](docs/adr/002-themes-natifs.md)). Ils entrent dans l'image sous
forme de JAR ([ADR-003](docs/adr/003-jar-dans-providers.md)).

| Thème                               | Source visuelle                                                         | Types                                     |
| ----------------------------------- | ----------------------------------------------------------------------- | ----------------------------------------- |
| [`aucoin`](themes/aucoin/README.md) | [aucoin-design-system](https://github.com/laucoin/aucoin-design-system) | Connexion, compte, administration, emails |
| [`sgdf`](themes/sgdf/README.md)     | [sgdf-ui](https://gitlab.com/sgdf/projets-benevoles/sgdf-ui)            | Connexion, compte, administration, emails |

[`shared`](themes/shared/README.md) n'est pas un thème à choisir : il porte les pages de connexion et le gabarit d'email
communs aux deux.

| Dossier     | Contenu                                        |
| ----------- | ---------------------------------------------- |
| `themes/`   | Thèmes natifs Keycloak, un dossier par thème   |
| `docs/adr/` | [Décisions d'architecture](docs/adr/README.md) |
| `.claude/`  | Agents, skills et permissions de l'IA          |

Instructions pour les agents IA, en anglais : [CLAUDE.md](CLAUDE.md). Elles s'appuient en partie sur la configuration
globale de [Ponos](https://github.com/laucoin/Ponos), dépôt privé : format de réponse, rédaction des issues et des ADR,
livraison, relecture. Ce dépôt ne garde que ce qui lui est propre.

## Comment l'utiliser ? ⚙️

### Prérequis pour contribuer

- [NVM](https://github.com/nvm-sh/nvm) pour Node (version dans [`.nvmrc`](.nvmrc)) et
  [pnpm](https://pnpm.io/installation)
- [Docker](https://docs.docker.com/get-docker/) pour lancer Keycloak en local

#### Versions supportées

| Outil    | Version                             | Politique                                 |
| -------- | ----------------------------------- | ----------------------------------------- |
| Node     | Celle de [`.nvmrc`](.nvmrc)         | LTS seulement, montée par une PR dédiée   |
| Keycloak | Celle de [`Dockerfile`](Dockerfile) | Dernière stable, montée par une PR dédiée |

### Installer

1. Cloner ce dépôt avec :
   ```shell
   git clone git@github.com:laucoin/aucoin-keycloak.git
   ```
2. Se placer dans le répertoire du projet
   ```shell
   cd aucoin-keycloak/
   ```
3. Donner à pnpm l'accès à GitHub Packages, une fois par poste : `read:packages` ajouté au jeton de `gh`, et la ligne
   d'authentification dans `~/.npmrc`, sans secret ([ADR-007](docs/adr/007-acces-par-github-packages.md))
   ```shell
   gh auth refresh -h github.com -s read:packages
   grep -qs '^//npm.pkg.github.com/:_authToken=' ~/.npmrc ||
     printf '\n%s\n' '//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}' >> ~/.npmrc
   ```
4. Installer Node et les dépendances, avec le jeton de `gh` passé le temps de la commande
   ```shell
   nvm install && npm install --global pnpm && NODE_AUTH_TOKEN=$(gh auth token) pnpm install
   ```
   Une erreur 401 sur `npm.pkg.github.com` : l'étape 3 n'a pas été faite, ou le jeton de `gh` n'a pas `read:packages`.
5. Créer le fichier de variables locales, puis y choisir les mots de passe
   ```shell
   cp .env.example .env
   ```
6. Activer les hooks git : message de commit en Conventional Commits, confirmation avant un push sur `main`, un push
   forcé ou une suppression de branche
   ```shell
   git config core.hooksPath .githooks
   ```

### Lancer Keycloak en local

```shell
NODE_AUTH_TOKEN=$(gh auth token) docker compose up
```

Keycloak sur PostgreSQL, données dans `data/` (jamais commité ; le supprimer repart d'une base vide). Console d'admin
sur [localhost:8080](http://localhost:8080), identifiants de `.env`. Le dossier `themes/` est monté sans cache : une
modification se voit en rechargeant la page, le dossier passant avant le JAR de l'image. `pnpm install` y copie les
sources visuelles (`copy-sources.sh`) : le relancer après une montée de version. L'image locale est construite depuis le
même [`Dockerfile`](Dockerfile) que l'image publiée.

Les identifiants d'admin de `.env` ne servent qu'à la création de la base : après un changement, supprimer `data/`.

Vérifier que l'image construite démarre, comme le fait la CI :

```shell
NODE_AUTH_TOKEN=$(gh auth token) ./build-image.sh aucoin-keycloak
```

### Utiliser en remote

Deux possibilités, selon qu'on déploie son propre Keycloak ou qu'on ajoute les thèmes à un Keycloak existant.

| Possibilité    | Pour qui                                         | Montées de Keycloak                          |
| -------------- | ------------------------------------------------ | -------------------------------------------- |
| Image Docker   | Un Keycloak déployé à partir de ce dépôt         | Suivies ici : Dependabot, image reconstruite |
| JAR des thèmes | Un Keycloak existant, géré par quelqu'un d'autre | À la charge de l'exploitant de ce Keycloak   |

Dans les deux cas, le thème se choisit ensuite par realm : console d'admin, _Realm settings_ > _Themes_. Avec l'image
Docker, un realm sans thème choisi prend `aucoin`, en local comme en remote.

#### Image Docker

Image publiée sur GHCR (package à rendre public par le propriétaire du dépôt), à épingler sur `X.Y.Z-kc<keycloak>`, le
seul tag qui ne bouge pas tant que sa version reste parmi les 5 dernières. Pour l'essayer :

```shell
docker run -p 8080:8080 -e KC_BOOTSTRAP_ADMIN_USERNAME=admin -e KC_BOOTSTRAP_ADMIN_PASSWORD=<mot de passe> \
	ghcr.io/laucoin/aucoin-keycloak:X.Y.Z start-dev
```

En production : `start`, avec nom d'hôte, HTTPS et base de données, voir la
[documentation Keycloak](https://www.keycloak.org/server/containers).

| Tag d'image          | Contenu                                                            |
| -------------------- | ------------------------------------------------------------------ |
| `X.Y.Z`              | Version `X.Y.Z` du dépôt, suit les correctifs de Keycloak          |
| `X.Y.Z-kc<keycloak>` | Version `X.Y.Z` du dépôt sur une version précise de Keycloak, fixe |
| `latest`             | Dernière version du dépôt                                          |
| `main`, `main-kc<…>` | État courant de `main`, pour tester avant une version              |
| `pr-<n>`             | État d'une PR ouverte, supprimé à sa fermeture                     |

Seules les 5 dernières versions restent dans le registre, avec tous leurs tags.

Dependabot lit GitHub Packages avec le secret Dependabot `DEPENDABOT_PACKAGES_TOKEN` (_Settings_ > _Secrets and
variables_ > _Dependabot_), un jeton ayant `read:packages`. Expiré, il bloque les montées du design system.

Dependabot propose chaque nouvelle version de Keycloak dans une PR ; une fois fusionnée à la main, la dernière version
du dépôt est reconstruite sur ce Keycloak, sans nouveau tag.

#### JAR des thèmes

1. Télécharger le JAR de la version voulue dans les assets de sa
   [release](https://github.com/laucoin/aucoin-keycloak/releases), en vérifiant que la version de Keycloak visée est
   celle du serveur (tag d'image `X.Y.Z-kc<keycloak>` correspondant).
2. Le copier dans `/opt/keycloak/providers/` du Keycloak.
3. Reconstruire puis redémarrer Keycloak : `kc.sh build` (inutile en `start-dev` ou sans `--optimized`), puis
   `kc.sh start`.

## Contribuer 💻

La branche `main` contient la dernière version des thèmes. Une version est publiée quand le propriétaire lance le
workflow `Release` : semantic-release calcule `X.Y.Z` (sans préfixe) depuis les commits de `main` et écrit ses notes
dans la release GitHub et dans `CHANGELOG.md`.

> [!WARNING] Tout développement doit être fait sur une branche séparée : chaque changement atteint `main` via une pull
> request.

| Élément | Nommage                                                                                                       | Exemple                                  |
| ------- | ------------------------------------------------------------------------------------------------------------- | ---------------------------------------- |
| Branche | `<pseudo>/<type>/<n° issue>`, `ai/…` pour l'IA                                                                | `laucoin/feat/4`                         |
| Commit  | [Conventional Commits](https://www.conventionalcommits.org/) + n° d'issue                                     | `feat(#4): habille la page de connexion` |
| PR      | Vers `main`, ou la branche de la story précédente ; titrée comme un commit, avec le niveau de version attendu | `feat(#4): habille la page de connexion` |
| Version | Tag [semver](https://semver.org/lang/fr/) `X.Y.Z` posé par le workflow `Release`                              | `1.0.0`                                  |

| Changement                                                  | Version           |
| ----------------------------------------------------------- | ----------------- |
| Thème ou clé de message retiré, version Keycloak abandonnée | Majeure (`feat!`) |
| Thème, type ou page ajouté                                  | Mineure (`feat`)  |
| Correction visuelle                                         | Correctif (`fix`) |

- Issues et pull requests suivent les gabarits de [`.github/`](.github).

## Contributeurs 🧑‍💻

<table>
  <tbody>
    <tr>
      <td align="center" valign="top" width="14.28%"><a href="https://doc.laucoin.fr/resume"><img src="https://avatars.githubusercontent.com/u/31480129?v=4?s=100" width="100px;" alt="Luc AUCOIN"/><br /><sub><b>Luc AUCOIN</b></sub></a></td>
      <td align="center" valign="top" width="14.28%"><a href="https://claude.ai"><img src="https://github.com/anthropics.png" width="100px;" alt="Claude"/><br /><sub><b>Claude</b></sub></a><br />un ami fidèle</td>
    </tr>
  </tbody>
</table>
