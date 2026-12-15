# ADR-004 : Le thème ne dénature pas sa source visuelle

## Contexte

Une source visuelle peut assumer ses propres écarts d'accessibilité : sgdf-ui reprend les couleurs de la charte SGDF
telles quelles et documente les contrastes qui n'atteignent pas WCAG 2.2 AA (son ADR-003).

## Décision

Un thème reprend sa source telle quelle. Un écart que la source assume par sa propre décision est listé dans le
`README.md` du thème, avec son critère et la décision de la source ; un écart introduit par le thème reste bloquant.

## Conséquences

Corriger un tel écart relève de la source visuelle, pas du thème.
