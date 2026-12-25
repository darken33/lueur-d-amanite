# Anti-consensus : Lueur d'Amanite

Séance de l'Anti-Consensus Club (Wildcard, Level, Killjoy, Splinter) sur les choix de Fifi, après la revue de code. Leur rôle : challenger les choix, jamais voter, jamais décider à la place de la personne. Ce document sert de support à l'atelier : un constat, la réponse de Fifi, et ce qui reste ouvert.

## Ce qui a été challengé

### 1. La preuve que le jeu est bon

**Constat (Level).** Le jeu a été testé sur une machine simulée et sur un seul téléphone, un Samsung S24 récent. La difficulté a été réglée avec une luciole immobile et un joueur parfait simulé. Aucun joueur moyen n'a joué. On ne sait pas si c'est trop dur, trop facile ou amusant.

**Statut.** Ouvert. Aucune donnée sur des joueurs humains autres que Fifi.

### 2. Régler des chiffres, ou changer la règle

**Constat (Wildcard).** Pour empêcher la luciole de gagner sans bouger, on a réglé des chiffres, et une position gagne encore. Trois pistes qui attaquent la cause :

| Piste | Ce qu'elle change | Remarque de Level |
|---|---|---|
| Les amanites tirent des spores vers le bas (comme dans l'original) | Rester immobile devient dangereux | Aucune mesure ne dit que le jeu devient meilleur, seulement plus dur |
| La vague avance en continu, sans pas | Plus de vide qui revient toujours au même endroit | Exact : le vide vient du pas de 12 et de l'espacement de 46 |
| Un coup de vent pousse la luciole (abandonnée par Wildcard) | Bouge le joueur sans qu'il le décide | — |

**Statut.** Proposé, non décidé. Le trou de la position x=80 reste dans le jeu.

### 3. La règle « une seule goutte »

**Constat (Splinter).** Elle a été adoptée parce que Fifi se souvenait de l'original. Personne n'a demandé ce qu'elle donne pour un débutant : après trois tirs ratés, la luciole ne tire plus pendant plusieurs secondes.

**Statut.** Ouvert. À observer avec de vrais joueurs.

### 4. L'atelier tient-il en 3 heures ?

**Constat (Killjoy, Level).** Le vrai sujet du dossier est l'atelier, pas le jeu. La spec de 28 exigences a été écrite en 8 minutes avec un PM qui connaissait déjà les réponses. Les 1 h 30 mesurées sont la durée de Fifi, qui décide en quelques secondes. Aucune donnée sur le temps d'un participant.

**Réponse de Fifi.**
- Le premier code jouable est arrivé à 8 h 24, alors que la phase avait démarré à 8 h 18. Level confirme : les fichiers du jeu datent de 08:20.
- La phase de code a duré presque une heure parce qu'il y a eu beaucoup de tests et de mise au point. On aurait pu choisir d'autres options, et c'est ce qu'elle attend des participants.
- L'objectif principal est de comprendre la méthode. Elle serait très heureuse si chacun repartait avec un jeu différent.

**Réserve (Splinter).** Les six minutes reposent sur une spec déjà écrite. Un participant qui part de zéro n'a pas ça.

**Idée (Wildcard, non décidée).** Évaluer l'atelier sur la spec écrite plutôt que sur le jeu fini, ou donner à chacun une spec à moitié finie dont il tranche les trous.

### 5. L'installation n'est dans aucun chrono

**Constat (Level).** Avant le premier « début party mode », il a fallu installer BMAD, configurer les modules et générer les dossiers. Ce temps n'est dans aucune ligne du chrono. Chez un participant, ça se fait sur son ordinateur, avec son réseau, son compte et ses quotas.

**Question (Splinter).** Si dix personnes sur quarante n'y arrivent pas, que fait-on à la minute 20 ?

**Réponse de Fifi.** On peut proposer un dépôt avec tout installé.

**Compléments.** Wildcard : mettre en binôme ceux dont ça ne marche pas. Splinter : le dépôt actuel contient déjà le jeu terminé et sa spec. Un participant qui le clone voit la réponse. Il faut un dépôt propre, sans le jeu.

**Statut.** Décision de principe de Fifi : dépôt prêt à l'emploi. Le dépôt propre reste à créer.

### 6. « On ne vérifiera plus le code, seulement la spec et les tests »

**Réponse de Fifi.** La revue humaine s'occupera de vérifier que la spec est correcte, de vérifier les tests automatisés, et d'effectuer ses propres tests. Les phases de relecture de la spec et de tests manuels seront plus importantes. C'est ce qui s'est passé dans cet atelier.

**Ce qui lui donne raison (Splinter, Level).**
- La spec disait « tire toutes les 400 ms ». Le code faisait exactement ça. Le jeu était mauvais. C'est un humain qui jouait qui l'a vu.
- Le plantage du bouton Rejouer passait tous les tests automatiques. Ce sont les relecteurs qui l'ont trouvé.

**Ce qui n'est pas encore vrai (Level).**
- Les tests ont été écrits par l'agent qui avait écrit le code.
- Les 27 contrôles automatiques ne sont pas dans le dépôt : ils sont restés dans un dossier temporaire de la session.
- La relecture de la spec dans cet atelier s'est résumée à trois confirmations et à un contrôle rapide. REQ-14 (défaite au contact, jamais déclenchée seule) est passée à travers, et n'a été trouvée que par la revue de code, une heure plus tard.

**Idées (Wildcard).**
- Une phase « relecture de la spec » avant le code, avec l'Anti-Consensus Club (environ dix minutes), pour trouver ce qui ne peut pas se passer. Splinter est d'accord : ce n'est pas un doublon de la revue de code, c'est avant.
- Livrer le script de test avec la spec, dans le dépôt.
- Demander à chaque participant d'écrire trois cases à cocher à la main avant de lancer le code, puis de les comparer au résultat.

**Statut.** Idées proposées, non décidées.

## Ce qui reste ouvert

| # | Question | Qui la pose |
|---|---|---|
| 1 | Aucun joueur humain autre que Fifi n'a testé le jeu | Level |
| 2 | Le trou de la position x=80 : régler des chiffres ou changer la règle (spores, vague continue) | Wildcard |
| 3 | Que donne « une seule goutte » pour un débutant ? | Splinter |
| 4 | Temps réel d'un participant pour le cycle complet | Killjoy, Level |
| 5 | Temps d'installation, absent du chrono | Level |
| 6 | Créer un dépôt propre, sans le jeu terminé | Splinter |
| 7 | Mettre les tests automatiques dans le dépôt | Splinter |
| 8 | Ajouter une phase de relecture de la spec avant le code | Wildcard, Splinter |
| 9 | Quelle chose le participant doit-il vérifier de ses propres yeux, que ni la spec ni les tests ne verront à sa place ? | Killjoy |

La question 9 n'a pas reçu de réponse pendant la séance.

## Ce que la séance a montré

- Un accord facile se repère à ce qu'il n'a besoin d'aucune preuve. « L'atelier tient en 3 heures » était admis par tous jusqu'à ce que Splinter demande ce qui le prouvait.
- La réponse de Fifi sur la revue humaine a corrigé une mauvaise lecture de Splinter. Un désaccord peut venir d'une phrase mal comprise, pas d'un vrai écart.
- Les relecteurs n'ont décidé de rien. Les seules décisions de cette séance sont celles de Fifi : le dépôt prêt à l'emploi, et la place de la spec et des essais à la main dans la revue humaine.
