---
title: "Lueur d'Amanite"
template: prd-epic
label: "Epic PRD"
version: 1.3.0
description: "One capability's requirements, with or without a parent PRD: journeys, EARS requirements, rules, measures."
not_for: "Work with several capabilities, which needs its outcomes and epic map first (`prd`); a hobby project, or an idea to try before committing (`prototype-plan`); a single story, which is a story ticket from Sofia (`bmad-agent-po`); a regulated or contracted baseline (`srs`)."
agents: [bmad-agent-pm]
facilitation_order: [context, invariants, journeys-and-flows, rules-edge-cases-and-failure-modes, requirements, instrumentation, seams, product-specifics, changes-to-the-parent, chunky-story-slice-map, open-questions]
guidance: /home/pbousquet/Workspace/PERSO/devoxx/.agents/skills/bmod-method/doc-templates/guidance-method.md
rubric: /home/pbousquet/Workspace/PERSO/devoxx/.agents/skills/bmod-method/doc-templates/rubric-planning.md
status: final
sources:
  - ../lueur-d-amanite-brief.md
created: 2026-12-25
updated: 2026-12-25
view: offer
mode: freeform
---

# Lueur d'Amanite

## Table of Contents

- [Context](#context)
- [Invariants](#invariants)
- [Journeys and flows](#journeys-and-flows)
- [Requirements](#requirements)
- [Rules, edge cases and failure modes](#rules-edge-cases-and-failure-modes)
- [Instrumentation](#instrumentation)
- [Product specifics](#product-specifics)
- [Chunky story slice map](#chunky-story-slice-map)
- [Open questions](#open-questions)

## Context

Jeu mobile (PWA installable) inspiré de Space Invaders, sans parent PRD. Promesse : « Défends la forêt de l'invasion des amanites avec une luciole ».

- **Qui :** les participants d'un atelier Devoxx France de 3 heures, et Fifi qui le teste. Le jeu sert de support pour comprendre la méthode.
- **Univers :** forêt après la pluie. Ennemis : amanites tue-mouches en vague. Joueur : une luciole. Tirs : gouttes de lumière.
- **Contrôle :** un seul pouce, déplacement horizontal. Tir automatique, une seule goutte à l'écran : la luciole retire 150 ms après la disparition de la précédente.
- **Défaite :** une amanite franchit la ligne du bas (invisible, une hauteur d'amanite au-dessus de la luciole), ou la luciole perd ses trois niveaux de lueur, touchée par des spores. Écran de fin : « la lueur s'éteint », score, bouton Rejouer.
- **Ajouts décidés après l'atelier (version 1.3.0) :** spores des amanites et lueur de la luciole en trois niveaux, phalène bonus, feuilles qui protègent. Le détail est dans les histoires S4 à S6.
- **Hors périmètre (options) :** son, script de test automatique.
- **Stakes :** loisir et atelier. Les valeurs de réglage sont des points de départ, à ajuster sur téléphone.

## Invariants

- **INV-1 — Un seul doigt :** Le jeu shall se jouer avec un seul doigt, sans bouton de tir.
- **INV-2 — Réglages centralisés :** Le jeu shall lire toutes les valeurs de réglage (délai entre deux tirs, vitesse de la goutte, délais de pas, points, tailles de vague) et de présentation (positions et tailles à l'écran, textes, couleurs, proportions des formes) depuis un seul bloc de paramètres. Deux choses restent hors du bloc : le pas fixe de 60 images par seconde et les garde-fous de la boucle de jeu (durée maximale d'une image, nombre maximal de pas rattrapés).

## Journeys and flows

**UJ-1 — Fifi défend la forêt.** Fifi ouvre Lueur d'Amanite sur son téléphone.
1. Elle lance une partie. Le jeu affiche 18 amanites en 3 lignes de 6 et la luciole en bas (REQ-05).
2. Elle pose le pouce et le glisse. La luciole suit son doigt à l'horizontale et tire seule (REQ-01, REQ-03, REQ-04).
3. Une goutte touche une amanite. L'amanite disparaît et le score monte de 10, 20 ou 30 points selon sa ligne (REQ-09, REQ-11).
4. La vague touche un bord, descend d'une ligne et repart dans l'autre sens. Chaque amanite éliminée accélère la vague (REQ-07, REQ-08).
5. Elle élimine la dernière amanite. Une nouvelle vague apparaît, un peu plus rapide, et le score est conservé (REQ-13).

**UJ-2 — La lueur s'éteint.** Une amanite franchit la ligne du bas (REQ-15), ou la luciole reçoit une troisième spore (REQ-38).
1. Le jeu affiche « la lueur s'éteint », le score final et un gros bouton Rejouer (REQ-17).
2. Fifi appuie sur Rejouer. Une partie neuve commence avec le score à 0 (REQ-18).

**UJ-3 — Installer le jeu.** Fifi ouvre la page dans le navigateur de son téléphone et l'ajoute à l'écran d'accueil. L'icône apparaît, le jeu se lance avec un écran de démarrage (REQ-19, REQ-20).

## Requirements

### Contrôle et tir
- **REQ-01 — Mouvement relatif :** WHILE le joueur glisse un doigt sur l'écran, la luciole shall se déplacer à l'horizontale du même écart que le doigt depuis le point de départ du toucher, bornée aux bords de l'écran.
- **REQ-30 — Un seul doigt aux commandes :** WHILE un doigt pilote la luciole, le jeu shall ignorer tout autre doigt posé sur l'écran, jusqu'à ce que le premier doigt soit levé. Quand le premier doigt est levé, la luciole ne bouge plus tant qu'un nouveau toucher n'a pas eu lieu.
- **REQ-02 — Hauteur fixe :** La luciole shall rester à une hauteur fixe.
- **REQ-03 — Tir automatique :** WHILE une partie est en cours et qu'aucune goutte n'est à l'écran, la luciole shall tirer une goutte 150 ms après la disparition de la goutte précédente, ou 150 ms après le début de la partie pour la première. Une goutte disparaît quand elle touche une amanite (REQ-09) ou quand elle quitte le haut de l'écran (REQ-10).
- **REQ-04 — Origine du tir :** WHEN la luciole tire, la goutte shall partir du centre de la luciole et monter à la verticale.
- **REQ-28 — Une seule goutte :** WHILE une goutte est à l'écran, la luciole shall ne pas tirer.
- **REQ-10 — Goutte perdue :** IF une goutte quitte le haut de l'écran, THEN le jeu shall supprimer la goutte.

### Vague d'amanites
- **REQ-05 — Vague initiale :** WHEN une partie démarre, le jeu shall afficher 18 amanites en 3 lignes de 6.
- **REQ-06 — Pas latéral :** WHILE une partie est en cours, la vague shall avancer d'un pas latéral à chaque délai de pas, fixé à 500 ms au départ.
- **REQ-07 — Descente :** WHEN une amanite touche un bord latéral de l'écran, la vague shall descendre d'une ligne et inverser sa direction.
- **REQ-08 — Accélération :** WHEN une amanite est éliminée, le jeu shall réduire le délai de pas de 40 ms, jusqu'à un minimum de 150 ms.
- **REQ-13 — Nouvelle vague :** WHEN la dernière amanite d'une vague est éliminée, le jeu shall afficher une nouvelle vague de 18 amanites, avec un délai de pas de départ réduit de 100 ms par vague (minimum 300 ms), et conserver le score.

### Collisions et score
- **REQ-09 — Élimination :** WHEN une goutte touche une amanite, le jeu shall supprimer cette amanite et la goutte. Si une goutte touche deux amanites dans la même image, le jeu shall éliminer seulement la première touchée en montant.
- **REQ-11 — Points :** WHEN une amanite est éliminée, le jeu shall ajouter 10 points au score pour la ligne du bas, 20 points pour la ligne du milieu et 30 points pour la ligne du haut.
- **REQ-12 — Affichage du score :** WHILE une partie est en cours, le jeu shall afficher le score courant, en petit, en haut à gauche de l'écran.

### Défaite et reprise
- **REQ-14 — Retirée.** La défaite au contact de la luciole n'existe plus. La ligne du bas est au-dessus de la luciole : le contact ne pouvait jamais se produire seul. Décision de Fifi après la revue de code. Le numéro n'est pas réutilisé.
- **REQ-15 — Défaite à la ligne :** IF une amanite franchit la ligne du bas, THEN le jeu shall terminer la partie. La ligne est invisible et placée une hauteur d'amanite au-dessus de la luciole.
- **REQ-16 — Un seul game over :** IF plusieurs amanites franchissent la ligne dans la même image, THEN le jeu shall afficher un seul écran de fin.
- **REQ-17 — Écran de fin :** WHEN la partie se termine, le jeu shall afficher le texte « la lueur s'éteint », le score final et un bouton Rejouer.
- **REQ-18 — Rejouer :** WHEN le joueur appuie sur le bouton Rejouer, le jeu shall démarrer une partie avec le score à 0, la vague initiale et le délai de pas de départ.

### Écrans et affichage
- **REQ-23 — Portrait :** Le jeu shall s'afficher en portrait, avec une zone de jeu au format 9 sur 16.
- **REQ-31 — Paysage sur écran tactile :** WHILE l'écran d'un appareil tactile est en paysage, le jeu shall mettre la partie en pause et afficher le message « tourne ton téléphone » sur toute la page, sans tenir compte des touchers. WHEN l'appareil revient en portrait, le jeu shall retrouver l'écran de pause de REQ-22. Sur un appareil à souris, le jeu ne change rien en paysage.
- **REQ-24 — Pas de défilement :** WHILE une partie est en cours, le jeu shall empêcher les gestes du joueur de faire défiler la page.
- **REQ-25 — Écran de démarrage :** WHEN le jeu se lance, le jeu shall afficher un écran de démarrage avec le titre « Lueur d'Amanite » et démarrer la partie au premier toucher.
- **REQ-26 — Couleur par ligne :** Le jeu shall afficher les amanites de chaque ligne dans une couleur différente.
- **REQ-27 — Mode debug :** WHERE le mode debug est activé dans le bloc de paramètres, le jeu shall afficher le numéro de version et le nombre d'images par seconde.

### Spores et lueur
- **REQ-34 — Trois niveaux de lueur :** WHEN une partie commence, la luciole shall avoir trois niveaux de lueur.
- **REQ-35 — Une lueur qui se voit :** Le jeu shall afficher le halo de la luciole plus petit et plus sombre à chaque niveau de lueur perdu, et montrer le nombre de niveaux restants par des points lumineux sous le score.
- **REQ-36 — Spores :** WHILE une partie est en cours, les amanites shall lâcher des spores : à intervalle régulier, l'amanite la plus basse d'une colonne tirée au hasard lâche une spore qui tombe tout droit. Le jeu shall limiter le nombre de spores à l'écran. L'intervalle raccourcit à chaque vague, jusqu'à un minimum.
- **REQ-37 — Spore reçue :** WHEN une spore touche la luciole hors de sa période de protection, la luciole shall perdre un niveau de lueur, la spore disparaître, et la luciole être protégée pendant un court délai en clignotant. Une spore qui sort par le bas disparaît sans effet.
- **REQ-38 — Lueur éteinte :** IF la luciole n'a plus aucun niveau de lueur, THEN le jeu shall terminer la partie (écran de REQ-17).
- **REQ-46 — Hasard reproductible :** WHERE une graine est donnée dans le bloc de paramètres, le jeu shall tirer ses choix au hasard (spores, phalène) de façon reproductible.

### Phalène
- **REQ-39 — La phalène passe :** WHILE une partie est en cours, le jeu shall faire traverser le haut de l'écran par une phalène, de temps en temps, dans un sens tiré au hasard. Une seule phalène à la fois. Elle ne fait aucun mal.
- **REQ-40 — Phalène touchée :** WHEN une goutte touche la phalène, le jeu shall ajouter au score un nombre de points tiré parmi une liste, afficher ce nombre à l'endroit touché, et faire disparaître la phalène et la goutte. La phalène ne rend aucun niveau de lueur.

### Feuilles
- **REQ-41 — Quatre feuilles :** WHEN une partie ou une nouvelle vague commence, le jeu shall poser quatre feuilles entre les amanites et la luciole, intactes.
- **REQ-42 — Les feuilles arrêtent les spores :** WHEN une spore touche une feuille, la feuille shall perdre un point de solidité et la spore disparaître. La feuille se dessine verte, jaunie, trouée, puis disparaît.
- **REQ-43 — La lumière passe :** Les gouttes de la luciole shall traverser les feuilles sans les abîmer.
- **REQ-44 — Feuilles écrasées :** WHEN une amanite recouvre une feuille, la feuille shall disparaître.

### Pause
- **REQ-21 — Pause en arrière-plan :** WHEN l'application passe en arrière-plan, le jeu shall mettre la partie en pause.
- **REQ-22 — Reprise :** WHEN le joueur touche l'écran après une pause, le jeu shall reprendre la partie.

### Installation
- **REQ-19 — PWA installable :** Le jeu shall être installable sur l'écran d'accueil d'un téléphone, avec une icône et un écran de démarrage.
- **REQ-20 — Lancement hors ligne :** WHILE l'appareil est hors ligne, le jeu shall se lancer depuis les fichiers déjà installés.
- **REQ-29 — Version cohérente :** IF le numéro de version du jeu diffère de celui du nom du cache hors ligne, THEN la publication shall échouer avant de mettre le jeu en ligne.
- **REQ-32 — Mise à jour sans rien perdre :** WHEN une nouvelle version du jeu est prête pendant que le jeu tourne, THEN le jeu shall la charger au premier moment où rien n'est perdu : sur l'écran de démarrage, ou quand le joueur touche Rejouer. Le jeu shall ne jamais se recharger pendant une partie ni pendant une pause.
- **REQ-33 — Politique de contenu :** Le jeu shall déclarer une politique de contenu qui n'autorise que ses propres fichiers : aucun script, image, style ni connexion venant d'un autre site.

## Rules, edge cases and failure modes

| Cas | Comportement |
|---|---|
| Le doigt sort de l'écran | La luciole reste à sa dernière position (REQ-01) |
| Une nouvelle version arrive pendant une partie | La partie continue ; la nouvelle version se charge à Rejouer (REQ-32) |
| Une spore touche la luciole pendant sa protection | Rien ne se passe, la spore traverse (REQ-37) |
| Une spore touche la luciole et une amanite franchit la ligne dans la même image | Un seul game over (REQ-16, REQ-38) |
| Une goutte touche la phalène et une amanite dans la même image | La goutte disparaît sur la première touchée ; l'autre cible reste (REQ-09, REQ-40) |
| La luciole se tient sous une feuille | La feuille arrête les spores jusqu'à ce qu'elle disparaisse ; les gouttes de la luciole passent (REQ-42, REQ-43) |
| Un téléphone passe en paysage pendant la partie | Pause et message « tourne ton téléphone » ; retour en portrait : écran de pause, un toucher reprend (REQ-31, REQ-22) |
| Une fenêtre d'ordinateur est plus large que haute | Le jeu reste jouable, rétréci (REQ-31) |
| Un deuxième doigt se pose pendant la partie | Il est ignoré, le premier doigt garde la luciole (REQ-30) |
| Le premier doigt est levé alors qu'un deuxième reste posé | La luciole reste en place ; un nouveau toucher reprend la main (REQ-30) |
| Plusieurs amanites franchissent la ligne dans la même image | Un seul game over (REQ-16) |
| La vague atteint le minimum de délai (150 ms) | Le délai ne descend plus (REQ-08) |
| Une goutte touche deux amanites dans la même image | La goutte élimine la première touchée en montant et disparaît (REQ-09) |
| L'appli passe en arrière-plan | La partie se met en pause (REQ-21) |
| Pendant l'écran de fin | Les amanites et la luciole ne bougent plus ; seul Rejouer répond |

## Instrumentation

Aucun objectif chiffré en production. La vérification se fait à la main sur un téléphone, avec la liste des REQ ci-dessus. Le temps de chaque phase de l'atelier est noté dans [chrono.md](../../chrono.md).

## Product specifics

### Produit grand public (ton et plateforme)
- **Ton :** doux et poétique (une lueur, une forêt humide). Fond bleu-vert très sombre, chapeaux rouges à points blancs, gouttes de lumière jaune.
- **Plateforme :** navigateur mobile, en portrait, sur un seul fichier HTML avec un canvas, un manifest et un service worker, sans étape de build.
- **Visuels :** formes dessinées en code sur le canvas, sans fichiers d'images. Formes et couleurs vivent dans le bloc de paramètres (INV-2), pour changer d'univers sans tout réécrire. Les amanites ont une couleur par ligne.
- **Boucle de jeu :** pas fixe à 60 images par seconde, avec les délais mesurés en vraies millisecondes. Les positions s'expriment en pourcentages de la zone de jeu.
- **Hors ligne :** le service worker met en cache tous les fichiers du jeu à la première visite et sert le cache d'abord. Le nom du cache porte un numéro de version, qui doit rester identique à celui du jeu (REQ-29) : le service worker doit changer d'octets à chaque version pour que les téléphones détectent la mise à jour, donc le numéro reste écrit dans les deux fichiers, et un script de contrôle le vérifie à la publication. Une nouvelle version est prête dès que le service worker la prend en charge ; le jeu la charge sans rien interrompre (REQ-32).
- **Icône :** un point lumineux jaune (la luciole) sur fond bleu-vert très sombre, lisible en petit. L'écran de démarrage a un fond uni avec le titre.
- **Goutte :** vitesse de 560 unités par seconde, une seule à l'écran.
- **Valeurs de départ des ajouts (à valider, tout dans le bloc de paramètres, INV-2) :**
  - *Lueur :* 3 niveaux ; halo à 100 %, 70 %, 45 % de sa taille ; protection de 1500 ms après un coup ; trois points lumineux sous le score.
  - *Spores :* une toutes les 2000 ms à la vague 1, 150 ms de moins à chaque vague, minimum 900 ms ; 3 spores au plus à l'écran ; vitesse 200 unités par seconde (la goutte : 560) ; poussière gris-ocre, pas rouge, pour ne pas se confondre avec les amanites.
  - *Phalène :* toutes les 12 à 20 secondes ; vitesse 90 unités par seconde ; hauteur 40 (au-dessus de la vague) ; 50, 100 ou 150 points tirés au hasard, affichés 800 ms. Dessinée en code : deux ailes pâles qui battent, un petit corps.
  - *Feuilles :* 4 feuilles de 52 x 22, centrées sur x = 45, 135, 225 et 315, à la hauteur 490 ; 3 points de solidité ; restaurées à chaque vague et à chaque partie.
  - *Hasard :* une graine optionnelle (vide : aléatoire) pour que les tests soient reproductibles.
- **Tests :** à la main sur un vrai téléphone (celui de Fifi), pas seulement sur ordinateur, avec le mode debug. L'état du jeu doit être lisible depuis un script. Un script de test automatique est une option du backlog.

## Chunky story slice map

| Histoire | Résultat | Parcours |
|---|---|---|
| **S1 — La luciole défend la forêt** | Une partie jouable : mouvement, tir, vague, collisions, score, nouvelles vagues | UJ-1 |
| **S2 — La lueur s'éteint** | Conditions de défaite, écran de fin, Rejouer | UJ-2 |
| **S3 — Installer le jeu** | Le jeu s'installe sur le téléphone et se lance avec son icône | UJ-3 |
| **S4 — La lueur faiblit** | Spores, trois niveaux de lueur, halo qui rétrécit, hasard reproductible | UJ-1, UJ-2 |
| **S5 — La phalène** | Un bonus qui traverse le haut de l'écran | UJ-1 |
| **S6 — Les feuilles** | Quatre feuilles qui protègent des spores et s'abîment | UJ-1 |

**Matrice de couverture à 100 %**

| Exigence | Histoire |
|---|---|
| INV-1, INV-2 | S1 |
| REQ-01 à REQ-13, REQ-21 à REQ-28, REQ-30, REQ-31 | S1 |
| REQ-15 à REQ-18 (REQ-14 retirée) | S2 |
| REQ-19, REQ-20, REQ-29, REQ-32, REQ-33 | S3 |
| REQ-34 à REQ-38, REQ-46 | S4 |
| REQ-39, REQ-40 | S5 |
| REQ-41 à REQ-44 | S6 |

Aucune exigence n'est sans histoire.

## Open questions

- **OQ-1 — Cadence de tir :** elle dépend maintenant de la goutte (une seule à l'écran, délai de 150 ms, vitesse de 560 unités par seconde), après un test navigateur où une luciole immobile gagnait avec un tir à cadence fixe. À confirmer sur téléphone. Propriétaire : Fifi. Nécessaire avant la revue. Touche REQ-03. Ne bloque pas : c'est un paramètre (INV-2).
- **OQ-2 — Se cacher sous une feuille :** la luciole peut rester sous une feuille, qui arrête les spores, pendant que ses gouttes passent à travers. La feuille s'use en trois coups, mais c'est une cachette. À observer sur téléphone ; si elle rend les spores inutiles, rendre les feuilles plus fragiles ou plus petites. Propriétaire : Fifi. Ne bloque pas.
- **OQ-3 — Lueur jamais rendue :** les niveaux de lueur ne reviennent jamais (la phalène ne les rend pas, décision de Fifi). Une partie longue peut devenir très dure. À observer ; piste : rendre un niveau à chaque nouvelle vague. Propriétaire : Fifi. Ne bloque pas.
- **OQ-4 — Difficulté des spores :** aucun joueur autre que Fifi n'a testé le jeu (anti-consensus). Les valeurs de départ des spores sont à régler sur téléphone avant de conclure. Ne bloque pas : ce sont des paramètres.
