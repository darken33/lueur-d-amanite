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

Classés par ordre d'importance. Aucun n'est corrigé.

| # | Constat | Gravité | Pourquoi ça compte | Piste |
|---|---|---|---|---|
| 3 | **REQ-14 ne se déclenche jamais seule** : la défaite « au contact de la luciole » est impossible hors du cas simultané de REQ-16 | Moyenne | La spec promet une règle que le jeu ne peut pas faire vivre : la ligne du bas est une hauteur d'amanite au-dessus de la luciole, donc franchie avant tout contact | Décider : supprimer REQ-14, ou placer la ligne plus bas que le haut de la luciole |
| 4 | **Un second doigt prend la main** : un deuxième doigt posé pendant la partie reprend la luciole, le premier est ignoré | Moyenne | Un pouce qui glisse et un autre doigt qui effleure l'écran suffisent à perdre le contrôle | Garder le doigt de départ tant qu'il reste posé, ignorer les autres |
| 5 | **Le paysage rétrécit le jeu** au lieu de rester en portrait | Faible | REQ-23 dit « shall s'afficher en portrait ». Installée, la PWA est verrouillée en portrait. Dans le navigateur, non | Afficher un message « tourne ton téléphone » en paysage, ou accepter l'écart |
| 6 | **La version est écrite à trois endroits** : dans le jeu, dans le nom du cache et dans le README | Faible | Un oubli et le téléphone garde l'ancienne version sans qu'on comprenne pourquoi | Une seule source, ou une vérification avant de publier |
| 7 | **Des valeurs hors du bloc de réglages** : positions de l'écran, taille du bouton, textes à l'écran | Faible | INV-2 promet « un seul bloc de paramètres ». Ce n'est pas tout à fait vrai | Déplacer les valeurs de présentation dans `CONFIG` |
| 8 | **Service worker en « cache d'abord »** : une version cassée reste sur les téléphones jusqu'à la mise à jour du cache | Faible | Une erreur de déploiement est longue à rattraper. Aucune politique de contenu sur la page non plus | Avertir l'utilisateur qu'une mise à jour existe, ajouter une politique de contenu |
| 9 | **Spec : doublon dans « Product specifics »** : deux lignes « Tests » et « Test » | Faible | La spec fait foi, elle doit être propre | Supprimer la deuxième ligne |

## Cas sans test dédié

Le code les gère, mais aucun contrôle ne les prouve :

- une goutte qui touche deux amanites dans la même image (REQ-09) ;
- une amanite qui touche la luciole et franchit la ligne dans la même image (REQ-16) ;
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
