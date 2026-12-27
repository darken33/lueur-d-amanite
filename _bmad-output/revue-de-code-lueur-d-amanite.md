# Revue de code : Lueur d'Amanite

Revue faite en party mode par la Code Review Crew (sécurité, adversaire, cas limites, artisan, pragmatique), sur la version 0.1.2 du jeu. Les relecteurs ont lu le code. Rien n'a été exécuté en parallèle par des agents indépendants.

Ce document sert de support à l'atelier : un constat, sa cause, et ce qu'on a décidé.

## Corrigé pendant la revue (version 0.1.3)

| # | Constat | Cause | Preuve |
|---|---|---|---|
| 1 | Sur un navigateur sans `roundRect` (iOS 15 et avant), l'écran de fin reste figé et on ne peut plus rejouer | `ctx.roundRect` n'existe pas, et la boucle ne planifiait l'image suivante qu'après le dessin | Avant : la vague ne bouge plus après Rejouer. Après : elle avance |
| 2 | Une seule erreur de dessin tue le jeu définitivement | Aucune protection autour de la boucle | Avant : le jeu reste figé après une erreur injectée. Après : il continue |

Le plantage n'était pas visible sur le Samsung S24 de Fifi : son navigateur gère `roundRect`. Un test sur son téléphone ne l'aurait jamais montré.

## Restent à traiter

Aucun point de cette revue ne reste ouvert sur la branche `develop`. Sur `main` (version 0.1.4), les points 3 à 9 ne sont **pas** corrigés : ils attendent d'être reportés depuis `develop`.

## Traités sur la branche `develop`

Ces sept points ont été corrigés après la revue, dans la version `0.2.0-dev.7` (branche `develop`, publiée sous `/develop/`). Chacun a suivi la règle de l'atelier : la spec d'abord, puis le code.

| # | Constat | Ce qui a été fait | Preuve |
|---|---|---|---|
| 3 | REQ-14 (défaite au contact) ne se déclenche jamais seule | Décision de Fifi après mesure : **REQ-14 est retirée** (le numéro n'est pas réutilisé). On perd seulement en franchissant la ligne du bas. REQ-16 est reformulée : plusieurs amanites qui franchissent la ligne dans la même image donnent un seul écran de fin. UJ-2, la liste des défaites et le README sont à jour. Mesuré avant de décider : descendre la ligne ne changeait la durée d'une partie que de 0 à 3 s, donc la suppression ne change pas la difficulté | Test : sur 3 positions, la partie finit exactement quand le bas des amanites atteint la ligne (538 puis 578 pour 542), et `endGame` n'est appelé qu'une fois. Cas de plusieurs amanites ensemble : un seul game over |
| 4 | Un second doigt prend la main sur la luciole | Nouvelle exigence REQ-30 : tant qu'un doigt pilote la luciole, les autres sont ignorés ; quand il est levé, la luciole reste en place jusqu'à un nouveau toucher. Les commandes sont aussi libérées sur `pointercancel` et `lostpointercapture`, pour qu'elles ne restent jamais bloquées | Test écrit avant la correction : 6 contrôles sur 8 échouaient. Après : 8/8, avec des événements synthétiques et avec de vrais événements tactiles à deux doigts envoyés par le navigateur. Pas encore testé avec de vrais doigts sur un téléphone |
| 5 | Le paysage rétrécit le jeu au lieu de rester en portrait | Décision de Fifi : message et pause sur téléphone. Nouvelle exigence REQ-31 : sur un écran tactile en paysage, la partie se met en pause et la page affiche « tourne ton téléphone » ; au retour en portrait on retrouve l'écran de pause, un toucher reprend. Sur ordinateur, rien ne change | Test écrit avant le code : 3 contrôles sur 7 échouaient, 7/7 après (téléphone simulé en portrait puis paysage, ordinateur large). Rendu du message vérifié sur capture. Pas encore testé en tournant un vrai téléphone |
| 6 | La version est écrite à deux endroits (`index.html` et le nom du cache dans `sw.js`) | Elle reste écrite aux deux endroits, car `sw.js` doit changer d'octets à chaque version pour que les téléphones détectent la mise à jour. Nouvelle exigence REQ-29, script `check-version.sh`, et le workflow de publication échoue si les deux numéros diffèrent | Script testé sur un cas qui concorde et un cas qui diverge (code retour 1). Le contrôle a tourné sur GitHub au premier push de `develop` : « OK (main) 0.1.4 » et « OK (develop) 0.2.0-dev.3 » |
| 7 | Des valeurs de présentation hors du bloc `CONFIG` | INV-2 étendue dans la spec à la présentation (positions, tailles de texte, textes, couleurs, proportions des formes). Le code lit `CONFIG.layout`, `CONFIG.look`, `CONFIG.font` et de nouvelles couleurs. Restent hors du bloc : le pas fixe de 60 images par seconde et les garde-fous de la boucle | Déplacer le bouton ou changer la couleur du point lumineux dans `CONFIG` change le jeu. Rendu identique à `main` au bruit près, sauf la pause (comparaison peu concluante) |
| 8 | Service worker « cache d'abord » : une version cassée reste sur les téléphones | Décision de Fifi : rechargement discret. Nouvelle exigence REQ-32 : quand une nouvelle version est prête, le jeu se recharge seul sur l'écran de démarrage, ou quand on touche Rejouer, jamais pendant une partie ni une pause. Nouvelle exigence REQ-33 : politique de contenu qui n'autorise que les fichiers du jeu (`'unsafe-inline'` reste nécessaire pour le script et le style, car tout le jeu est dans un seul fichier HTML) | Test avec un vrai service worker et une vraie mise à jour publiée pendant le test : 3 cas (écran de démarrage, pendant la partie, Rejouer) et le blocage d'un script externe. Tous échouaient avant, 7/7 après. Pas encore testé sur un téléphone |
| 9 | Spec : doublon « Tests » / « Test » | Les deux lignes sont fusionnées en une | Lecture de la spec |

Précision sur le point 6 : la revue parlait de trois endroits, mais le README ne contenait que la consigne, pas le numéro. Il y en avait deux.

## Cas sans test dédié

Le code les gère, mais aucun contrôle ne les prouve (le cas contact et ligne dans la même image a disparu avec REQ-14) :

- une goutte qui touche deux amanites dans la même image (REQ-09) ;
- une goutte qui sort par le haut de l'écran (REQ-10).

## Sécurité

Rien d'exploitable. Le jeu ne reçoit aucune entrée externe, n'utilise aucun réseau et n'a aucune dépendance.

## Ce que la revue a montré

- Les tests automatiques de la phase 3 passaient tous, et le plantage existait quand même. Un test ne prouve que ce qu'il vérifie.
- Le trou le plus intéressant (REQ-14) n'est pas dans le code : il est dans la spec. Une règle écrite n'est pas une règle jouable.
- Le défaut le plus grave (n° 1) était invisible pour la personne qui testait. Il a fallu quelqu'un qui connaît les anciens navigateurs.

## Pour aller plus loin

- Relancer la revue avec un autre angle : l'anti-consensus (Wildcard, Level, Killjoy, Splinter) sur les règles de jeu.
- Faire corriger ces points par les participants, en partant de la spec.
