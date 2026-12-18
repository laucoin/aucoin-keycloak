# ADR-006 : La marque d'un client colore le bouton principal et le voile de la photo

Ne vaut que pour le thème `sgdf` : voir l'[ADR-009](009-couleur-par-application.md) pour `aucoin`.

## Contexte

sgdf-ui réserve la marque (farfadets, compagnons…) à la navigation et aux en-têtes (son ADR 11). La page de connexion
n'a ni l'un ni l'autre, et un thème reprend sa source telle quelle (ADR-004). Or un membre doit y reconnaître
l'application de sa branche.

## Décision

Par exception à l'ADR-004, la marque d'un client colore le bouton principal et le voile de la photo, et rien d'autre :
liens, textes et bordures restent bleus. Les couleurs et le texte posé dessus sont ceux des marques de sgdf-ui. Sans
marque, la page est celle d'avant.

## Conséquences

- Deux dosages n'existent pas dans sgdf-ui : le survol éclairci des marques à texte sombre et le voile assombri. Ils
  sont listés dans le `README.md` du thème.
- Une nouvelle marque ou une nouvelle photo demande de mesurer à nouveau les contrastes.
