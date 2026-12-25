# Lueur d'Amanite — brief issu du party mode

Document d'entrée pour la phase suivante (spécification vérifiable). Il consigne les décisions prises par Fifi pendant la phase 1. Tout ce qui est marqué « À trancher » reste ouvert et doit être fixé dans la spec.

## Promesse

> Défends la forêt de l'invasion des amanites avec une luciole.

- **Nom du jeu :** Lueur d'Amanite
- **Inspiration :** Space Invaders
- **Support :** PWA installable sur téléphone
- **Univers :** une forêt après la pluie (mousse humide, gouttes, fond bleu-vert très sombre, chapeaux rouges qui brillent)

## Décisions

| Sujet | Décision |
|---|---|
| Ennemis | Amanites tue-mouches, qui avancent en vague comme les envahisseurs |
| Joueur | Une luciole |
| Tirs | Petites gouttes de lumière |
| Contrôle | Un seul pouce : la luciole suit le doigt à l'horizontale, sans saut |
| Tir | Automatique, un tir toutes les 400 ms (paramètre modifiable, à vérifier sur téléphone) |
| Défaite | Une amanite touche la luciole, ou une amanite franchit la ligne du bas |
| Fin de partie | Texte « la lueur s'éteint », score, gros bouton « Rejouer » adapté au pouce |

## Périmètre

**Tranche minimale jouable :** luciole, vague d'amanites, tirs automatiques, collisions, score, game over, PWA installable (icône et écran de démarrage inclus, même si le jeu reste incomplet).

**Options (backlog à finir chez soi) :**
- Boucliers (érosion pixel par pixel, plus lourds qu'ils n'en ont l'air)
- Son (bloqué par le navigateur mobile tant que l'écran n'est pas touché, un écran de démarrage règle ce point)
- Soucoupe bonus (rangée avec les options sauf avis contraire de Fifi)

## Critères d'acceptation de départ (à vérifier à la main)

1. La luciole suit le pouce à l'horizontale.
2. La luciole tire à intervalle fixe, sans aucun appui.
3. Le tir part du centre de la luciole.
4. Une amanite touchée disparaît et le score monte.
5. La vague descend quand elle touche le bord de l'écran.
6. Une amanite qui touche la luciole termine la partie.
7. Une amanite qui franchit la ligne du bas termine la partie. La ligne est invisible et placée un peu au-dessus de la luciole.
8. Si les deux conditions se produisent dans la même image, il n'y a qu'un seul game over.
9. Le bouton « Rejouer » relance une partie propre.
10. Le jeu s'installe sur l'écran d'accueil du téléphone et se lance avec son icône.

## À trancher dans la spec

- Nombre de lignes d'amanites et vitesse de départ
- Accélération quand les amanites disparaissent (de combien ?). Sans chiffre, chaque agent invente le sien.
- Calcul du score
- Une seule vague ou plusieurs, et ce qui change entre elles
- Comportement exact des amanites quand elles atteignent le bord (descente en pas, vitesse)

## Contraintes techniques proposées (Winston)

- Un seul fichier HTML, un canvas, un manifest et un service worker. Aucun build.
- Visuels séparés de la logique (fichier d'images ou de sprites), pour qu'on puisse changer d'univers sans réécrire.
- À tester sur un vrai téléphone, pas seulement dans le navigateur de bureau.

## Objectif de l'atelier (rappel)

- **Principal :** comprendre la méthode (idée, spécification vérifiable, code, source de vérité = la spec).
- **Bonus :** avoir le jeu à la fin, ou pouvoir le finir chez soi grâce au backlog des options.
- Le chronométrage se fait dans [chrono.md](../chrono.md).
