# De l'idée au jeu rétro — environnement de départ

Atelier Devoxx France : *De l'idée au jeu rétro : une équipe d'agents IA pour vous challenger* (3 heures, méthode [BMAD](https://github.com/bmad-code-org/BMAD-METHOD)).

Ce dépôt contient **uniquement l'installation de BMAD**, déjà configurée. Il n'y a aucun jeu : c'est à vous de l'inventer, avec une équipe d'agents IA.

## Avant de commencer

Il vous faut :

- **git** ;
- **[uv](https://docs.astral.sh/uv/)** : les scripts de BMAD se lancent avec `uv run` ;
- un **agent de code** compatible avec les skills : [Claude Code](https://claude.com/claude-code) (skills dans `.claude/skills`), ou un outil qui lit `.agents/skills` ou `.vibe/skills`.

```bash
git clone --branch atelier-depart https://github.com/darken33/lueur-d-amanite.git mon-jeu
cd mon-jeu
```

Lancez ensuite votre agent de code **dans ce dossier**, puis vérifiez que BMAD répond en lui écrivant `bmad`.

## Le déroulé

Chaque étape produit un fichier dans `_bmad-output/`. Le fichier de l'étape précédente alimente la suivante.

1. **Idée** : lancez `party mode` et discutez de votre jeu avec l'équipe d'agents. Demandez un brief écrit.
2. **Spec** : demandez à John, le PM, de transformer le brief en spécification vérifiable, dont chaque critère se contrôle à la main.
3. **Code** : demandez à Amelia, la développeuse, de construire le jeu à partir de la spec. Jouez-y, puis corrigez la spec avant le code quand une règle ne vous convient pas.
4. **Revue** : lancez `party mode` avec le groupe `code-review-crew`, puis celui de l'`anti-consensus-club`, pour challenger votre travail.

Chronométrez-vous : écrivez l'heure de début et de fin de chaque étape.

## Contenu du dépôt

| Dossier | Rôle |
|---|---|
| `.claude/skills`, `.agents/skills`, `.vibe/skills` | les agents et les workflows BMAD, une copie par outil |
| `_bmad/` | la configuration et les scripts de BMAD |
| `_bmad-output/` | vos productions (vide au départ) |

Ne modifiez pas `_bmad/` ni les skills : vous n'en avez pas besoin pour jouer l'atelier.
