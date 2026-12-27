# Chrono de l'atelier Devoxx

Objectif : vérifier que le cycle tient en 3 heures.
Déclencheurs : dire « début <phase> » ou « fin <phase> » ; l'heure est notée à ce moment-là.

| Phase | Début | Fin | Durée | Corrections de l'agent | Blocage | Ressenti (1 phrase) |
|---|---|---|---|---|---|---|
| 1. Party mode (idée du jeu) | 08:39:42 | 08:51:34 | 11 min 52 s | | | | |
| 2. Cycle structuré : spec vérifiable | 07:58:14 | 08:06:34 | 8 min 20 s | | | | |
| 2b. Table ronde archi / UX / tests | 08:12:10 | 08:14:47 | 2 min 37 s | | | | |
| 3. Cycle structuré : code | 08:18:14 | 09:13:09 | 54 min 55 s | | | | |
| 4. Revue de code (si le temps) | 09:35:49 | 09:48:39 | 12 min 50 s | | | | |
| 5. Anti-consensus (si le temps) | 09:56:00 | 10:10:59 | 14 min 59 s | | | | |
| 6. v0.2.0 : points de la revue 6, 7, 9 (reconstitué) | 09:19:20 | 09:40:26 | 21 min 6 s | | | | |
| 6b. v0.2.0 : points de la revue 4, 3, 5, 8 (reconstitué) | 16:57:00 | 17:24:59 | 27 min 59 s | | | | |
| 7. v0.3.0 : idées du backlog et spec 1.3.0 (reconstitué) | 17:31:58 | 17:44:44 | 12 min 46 s | | | | |
| 7b. v0.3.0 : S4 spores et lueur (reconstitué) | 17:45:44 | 17:51:40 | 5 min 56 s | | | | |
| 7c. v0.3.0 : S5 phalène (reconstitué) | 17:54:09 | 18:00:55 | 6 min 46 s | | | | |
| 7d. v0.3.0 : S6 feuilles (reconstitué) | 18:03:44 | 18:12:51 | 9 min 7 s | | | | |

## Journal
- 08:39:42 — début party mode
- 08:51:34 — fin party mode (11 min 52 s)
- 07:58:14 — début spec
- 08:06:34 — fin spec (8 min 20 s)
- 08:12:10 — début table ronde archi/UX/tests
- 08:14:47 — fin table ronde (2 min 37 s), spec mise à jour
- 08:18:14 — début code
- 09:13:09 — fin code (54 min 55 s), testé et validé sur téléphone
- 09:35:49 — début revue de code
- 09:48:39 — fin revue de code (12 min 50 s), 2 défauts corrigés (0.1.3), 7 points restants
- 09:56:00 — début anti-consensus
- 10:10:59 — fin anti-consensus (14 min 59 s), 9 questions ouvertes notées

## Reconstitution des versions 0.2.0 et 0.3.0 (27 décembre 2026)

Ces deux phases n'ont pas été chronométrées en direct. Les lignes marquées « reconstitué » viennent de la transcription de la session (heure de chaque message de Fifi et de chaque réponse de l'équipe) et de l'historique git. Les heures sont à la seconde près.

Règle de mesure, la même que pour les phases précédentes : on compte du message de Fifi qui lance une étape à la réponse qui la livre. Les souvenirs HTML sont comptés à part. Deux mesures par version : le **temps de travail** (somme des étapes) et le **temps écoulé** (du premier message à la dernière réponse, avec les temps d'attente de Fifi entre les étapes).

| Version | Contenu | Temps de travail | Temps écoulé |
|---|---|---|---|
| **0.2.0** | Les 7 points de la revue restants (3, 4, 5, 6, 7, 8, 9) | **41 min 12 s** | 49 min 5 s (21 min 6 s le matin, 27 min 59 s l'après-midi) |
| **0.3.0** | Spec 1.3.0, spores et lueur (S4), phalène (S5), feuilles (S6) | **34 min 35 s** | 40 min 53 s |

- **0.2.0, détail par étape (temps de travail) :** point 6, 6 min 57 s ; point 7, 5 min 20 s ; point 9, 13 s ; mise à jour de la liste et poussée, 3 min 40 s ; point 4, 9 min 19 s ; point 3, 5 min 31 s (dont la question à Fifi sur la règle) ; point 5, 4 min 36 s ; point 8, 5 min 36 s.
- **0.3.0, détail par étape (temps de travail) :** idées du backlog et spec, 12 min 46 s ; S4, 5 min 56 s ; S5, 6 min 46 s ; S6, 9 min 7 s.
- **Pause entre les deux moitiés de la 0.2.0 :** de 09:45:39 à 16:55:05, hors des deux totaux.
- **Autres temps de Fifi, 0.3.0 :** poussée et mise en ligne complète à 18:17:19 (45 min 21 s depuis le premier message), puis 16 min 23 s d'essai sur téléphone (de 18:17:19 à 18:33:42).
- **Souvenirs HTML, hors des totaux :** v6, v7 et v8, environ 3 min 49 s pour v6 et v7 (v6 : 49 s plus 56 s de commit ; v7 : 2 min 4 s), 1 min 33 s pour v8.
- **Préparation avant la 0.2.0, hors phases :** accords corrigés et présentations poussées, 1 min 31 s (08:38:32 à 08:40:03) ; branche `atelier-depart`, 3 min 18 s (08:41:53 à 08:45:11) ; branche `develop`, workflow Pages et réouverture du party mode, 10 min 17 s (08:50:41 à 09:00:58).

Limite : ce sont des temps de session avec l'équipe d'agents, décisions de Fifi comprises. Ce ne sont pas des temps de participants d'un atelier.
