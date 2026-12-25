---
title: "Lueur d'Amanite — build S1, S2, S3"
ticket: ""
source: "_bmad-output/prd-epic-lueur-d-amanite/prd-epic-lueur-d-amanite.md"
status: built
interactive: true
review: "informelle, Code Review Crew (phase 4)"
baseline_revision: "NO_VCS"
---

# Résultat du build : Lueur d'Amanite

Fichiers produits : [index.html](../../index.html), [manifest.webmanifest](../../manifest.webmanifest), [sw.js](../../sw.js), [icon-192.png](../../icon-192.png), [icon-512.png](../../icon-512.png).

Pas de dépôt git dans ce dossier : aucun commit, `baseline_revision` vaut `NO_VCS`.

## Verification & AC Proof

Commande exécutée : `node check.mjs` (Playwright, Chromium, écran 390 x 844 tactile, horloge simulée), contre `python3 -m http.server` en local. Résultat (relancé après le passage à une seule goutte) : 27 contrôles sur 27 passent, aucune erreur console. Le script de test reste dans le dossier temporaire de la session. Il ne fait pas partie du livrable.

| ID | Implementation (file:line) | Executed Test / Command | Observed Result |
|---|---|---|---|
| INV-1 un seul doigt | index.html:196-210 | Parties jouées par un seul pointeur | Aucun bouton de tir, le jeu se joue au pointeur seul |
| INV-2 réglages centralisés | index.html:30-58 | Lecture du code | Tous les réglages sont dans `CONFIG` |
| REQ-01 mouvement relatif | index.html:208-210 | Glissement de 60 px écran | x0=180, x1=235,4, attendu 235,4. Bornes 10 et 350 respectées |
| REQ-02 hauteur fixe | index.html:36 | Captures d'écran | La luciole reste à y=580 |
| REQ-03 tir 150 ms après la disparition de la goutte | index.html:176-185 | Horloge simulée, 20 s de partie | Première goutte entre 130 et 170 ms. 19 retirs, tous entre 130 et 200 ms après la disparition |
| REQ-28 une seule goutte | index.html:176-185 | Même partie, échantillon toutes les 16 ms | Maximum 1 goutte à l'écran |
| REQ-04 origine du tir | index.html:179 | Lecture du code, capture de la fin | La goutte part de `shipX` (centre). Vérifié à l'œil sur la capture |
| REQ-05 vague initiale | index.html:87-96 | État du jeu | 18 amanites, lignes 6/6/6 |
| REQ-06 pas latéral 500 ms | index.html:129-142 | Horloge simulée | Pas de +12 entre 460 et 550 ms |
| REQ-07 descente | index.html:139-142 | Partie complète | La vague descend et s'inverse |
| REQ-08 accélération | index.html:150 | Partie complète | Délai minimum observé inférieur à 500 ms, jamais sous 150 ms. Le plancher de 150 ms n'a pas été atteint dans le test |
| REQ-09 élimination | index.html:154-171 | Partie complète | Amanites éliminées, score en multiples de 10. Le cas « deux amanites dans la même image » n'a pas de test dédié |
| REQ-10 goutte perdue | index.html:159 | Lecture du code | NOT VERIFIED par un test dédié |
| REQ-11 points 10/20/30 | index.html:149 | Partie complète | Score 120, 360 après 18 éliminations (6 x 60) |
| REQ-12 score en haut à gauche | index.html:302 | Capture [2-playing](../../../tmp/claude-1001/s/549568122065/scratchpad/shots/2-playing.png) | Affiché en petit, en haut à gauche |
| REQ-13 nouvelle vague | index.html:151 | Vague vidée par le script | Vague 2 : 18 amanites, score 360 conservé, délai 400 ms |
| REQ-14 défaite au contact | index.html:119-122 | Partie complète | Partie terminée. Le test n'indique pas quelle condition a déclenché la fin |
| REQ-15 défaite à la ligne | index.html:61-62, 123-124 | Partie complète | Idem : fin de partie observée, condition non distinguée |
| REQ-16 un seul game over | index.html:114 | État figé 2 s | Un seul passage à l'état `over`. Le cas « même image » n'a pas de test dédié |
| REQ-17 écran de fin | index.html:304-308 | Capture [3-over](../../../tmp/claude-1001/s/549568122065/scratchpad/shots/3-over.png) | « la lueur s'éteint », score, bouton Rejouer |
| REQ-18 Rejouer | index.html:98-105, 199 | Toucher sur le bouton, puis hors du bouton | Hors du bouton : rien. Sur le bouton : score 0, vague 1, 18 amanites, 500 ms |
| REQ-19 PWA installable | manifest.webmanifest, icônes | Lecture du manifest | `standalone`, `portrait`, icônes 192 et 512 présentes. Installation réelle NOT VERIFIED sur téléphone |
| REQ-20 hors ligne | sw.js, index.html:341 | Service worker actif, puis rechargement hors ligne | Cache `lueur-amanite-v0.1.2`, la page se charge sans réseau |
| REQ-21 pause en arrière-plan | index.html:217-220 | Événement `visibilitychange` simulé | État `paused`, rien ne bouge pendant 3 s |
| REQ-22 reprise au toucher | index.html:201 | Toucher après la pause | État `playing` |
| REQ-23 portrait 9:16 | index.html:223-231 | Mesure du canvas | Ratio 0,5625 |
| REQ-24 pas de défilement | index.html:214-216, style | Mesure de la page | Hauteur de page = hauteur d'écran, `touch-action: none`. Geste réel sur téléphone NOT VERIFIED |
| REQ-25 écran de démarrage | index.html:200, 289-294 | Capture [1-start](../../../tmp/claude-1001/s/549568122065/scratchpad/shots/1-start.png) | Titre affiché, la partie démarre au premier toucher |
| REQ-26 couleur par ligne | index.html:51-52 | Lecture des pixels du canvas | Trois couleurs distinctes (violet, orange, rouge) |
| REQ-27 mode debug | index.html:311 | Capture [5-debug](../../../tmp/claude-1001/s/549568122065/scratchpad/shots/5-debug.png) | Version et images par seconde affichées quand `debug` est vrai |

## Not verified

- Installation sur l'écran d'accueil et gestes réels sur le téléphone de Fifi : à faire à la main.
- Cadence (une goutte, délai de 150 ms, vitesse 560) et pas de 500 ms sur téléphone (OQ-1) : à confirmer à la main.
- Difficulté : avec une visée parfaite, la vague 1 est vidée en 13,1 s et l'amanite la plus basse atteint 498 sur 542. Luciole immobile : perdu à 25, 19, 35, 39 et 36 s, sauf à x=80 (85 s, 910 points) : il reste une position où la goutte passe toujours entre les colonnes.
- Fluidité à 60 images par seconde sur le téléphone : à lire avec `debug: true`.

## Rulings

- Ruling: les positions sont en unités d'une zone de 360 x 640 plutôt qu'en pourcentages - même proportion que la spec, plus simple à lire - aucun coût si la zone garde le format 9 sur 16.
- Ruling: les icônes sont deux fichiers PNG - Chrome exige un PNG 192 et 512 pour proposer l'installation - ce ne sont pas des visuels du jeu (qui restent dessinés en code).

## Changement après test navigateur

Fifi a constaté qu'une luciole immobile près d'un bord éliminait toutes les amanites. Mesure : immobile à x=40, 80 ou 130, le jeu tenait 3 vagues sans geste. Cause : la goutte tombe dans l'intervalle de 14 entre deux colonnes (largeur 32, pas 46) selon la position, avec un pas latéral de 12.

- REQ-03 : 400 ms devient 800 ms. REQ-06 : 800 ms devient 500 ms. REQ-13 reste inchangée : la vague 2 démarre à 400 ms, puis 300 ms au minimum.
- Spec mise à jour avant le code. Version du jeu et du cache : 0.1.1, pour que les navigateurs ne gardent pas l'ancienne version.
- Mesure après changement, luciole immobile : perdu à 25, 28, 34, 36, 38 et 60 s selon la position.

### Deuxième changement : une seule goutte (hypothèse de Fifi)

Dans l'original, une seule goutte est à l'écran. La luciole retire quand la goutte a touché ou quitté l'écran. Cela récompense la précision : un tir raté bloque la luciole, un tir qui touche une vague basse relance vite.

- REQ-03 réécrit, REQ-28 ajoutée (28 exigences), vitesse de la goutte 560, délai de 150 ms. Version 0.1.2.
- Spec modifiée avant le code, sur accord de Fifi.

## Review

Revue de code par la Code Review Crew (party mode), phase 4. Lecture du code par les relecteurs, sans sous-agents indépendants. Niveau : informel.

**Corrigé (version 0.1.3)**

| Constat | Cause | Preuve avant / après |
|---|---|---|
| Écran de fin figé, impossible de rejouer sur un navigateur sans `roundRect` (iOS 15 et avant) | `ctx.roundRect` absent, et la boucle ne planifiait l'image suivante qu'après le dessin | Avant : la vague ne bouge plus après Rejouer. Après : elle avance. Bouton dessiné par `pill()`, vérifié sur capture |
| Une seule erreur de dessin tuait le jeu pour de bon | `requestAnimationFrame` appelé en dernier, aucune protection | Avant : le jeu reste figé après une erreur injectée. Après : il continue |

Le Samsung S24 de Fifi gère `roundRect` : le plantage n'aurait pas été visible sur son téléphone. Il est visible sur d'autres.

**Constatés, non corrigés (décision de Fifi)**

- REQ-14 (défaite au contact) ne se déclenche jamais seule : la ligne de REQ-15 est une hauteur d'amanite au-dessus de la luciole, donc franchie avant. Elle ne joue que dans le cas simultané de REQ-16. Règle de la spec que le jeu ne peut pas vivre seule.
- La version est écrite en trois endroits (jeu, nom du cache, et ce fichier) à garder synchronisés à la main.
- Des positions d'écran, la taille du bouton et les textes sont dans le dessin, hors du bloc `CONFIG` (INV-2).
- Un second doigt posé pendant la partie reprend la main sur la luciole.
- En paysage, le jeu rétrécit au lieu de rester en portrait (REQ-23).
- Spec : deux lignes « Tests » et « Test » en doublon dans « Product specifics ».
- Service worker en cache d'abord : une version cassée reste sur les téléphones jusqu'à la mise à jour du cache. Pas de politique de contenu sur la page.
- Sécurité : aucune entrée externe, aucun réseau, aucune dépendance. Rien d'exploitable.

**Couverture :** pas d'exécution de revue indépendante. Cas toujours sans test dédié : une goutte touchant deux amanites, contact et ligne dans la même image.
