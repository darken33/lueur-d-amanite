# Qui suis-je ?

**Philippe Bousquet**, Architecte & Leader Java Community SQLI

- Passionné de dev depuis mes 9 ans
- Près de 30 ans d'expérience professionnelle
- Pilote la Veille & l'Innovation Java
- Ambassadeur IA sur Bordeaux

---

# Jouez !

<div class="grid grid-cols-3 gap-8 items-center">
<div>

**Lueur d'Amanite**

Défends la forêt de l'invasion des amanites avec une luciole.

Un Space Invaders au pouce, installable sur votre téléphone.

</div>
<img src="/jeu.png" class="h-90 mx-auto rounded-lg">
<img src="/qr-jeu.svg" class="w-60 bg-white rounded-lg">
</div>

<!--
Laisser jouer une minute. « Voilà où l'on va. » Adresse : darken33.github.io/lueur-d-amanite
-->

---

# De l'autocomplétion au vibe coding

| Autocomplétion | Agents | Vibe coding |
|---|---|---|
| « Je tape, l'IA complète. » | « Je délègue des tâches. » | « Je décris, ça code. » |
| Suggestions en ligne | Génération multi-fichiers | Très rapide pour prototyper |
| Pilotage manuel | Tests, docs, boucles itératives | **Intentions implicites** : dérive, incohérences |

---

# Cinq façons de construire du logiciel

| Années 70-80 | Années 90-2000 | Fin des années 90 | Années 2000 | Aujourd'hui |
|:---:|:---:|:---:|:---:|:---:|
| **Cycle en V** | **Agile** | **TDD** | **BDD** | **SDD** |
| « Tout écrire avant de commencer » | « On ne peut pas tout savoir au départ » | « D'abord le test » | « D'abord le comportement » | « D'abord la spécification » |

<br>

Le code est généré à partir de la spécification. **La spec est la source de vérité.**

---

# Spec-Kit : un framework qui discipline l'IA

1. **Constitution** : principes d'architecture et de développement
2. **Spécification et clarification** : lever les ambiguïtés
3. **Plan** : la conception technique
4. **Tâches** : des unités de travail
5. **Implémentation** : génération itérative

<br>

**Atelier 2026 :** un front créé à partir d'un contrat OpenAPI, puis un back existant rétro-spécifié et enrichi.

---

# Diverses approches

| Critère | Mode Plan | OpenSpec | Spec-Kit | BMad |
|---|---|---|---|---|
| Prototype | ★★★★★ | ★★★★☆ | ★★★☆☆ | ★★☆☆☆ |
| Produit stratégique | ★☆☆☆☆ | ★★☆☆☆ | ★★★★☆ | ★★★★★ |
| Startup | ★★★★★ | ★★★★☆ | ★★★☆☆ | ★★☆☆☆ |
| Centre de services | ★★☆☆☆ | ★★★☆☆ | ★★★★★ | ★★★☆☆ |
| Produit long terme | ★★☆☆☆ | ★★★☆☆ | ★★★★★ | ★★★★★ |
| Coût IA relatif | ★★★★★ | ★★★★☆ | ★★★☆☆ | ★☆☆☆☆ |

<small>Notre ressenti, pas une mesure. Plus d'étoiles = mieux ; sur la ligne « Coût IA », plus d'étoiles = moins cher.</small>

<!--
Transition : aujourd'hui, c'est BMad.
À RELIRE : ces notes datent du talk DevFest, à revoir pour la v7.
-->

---

# BMad v7

Un ensemble de **skills** pour votre assistant de code (Claude Code, Codex, Cursor…).

- **Des agents** qui portent un rôle et une personnalité
- **Des workflows** en plusieurs étapes
- **Des tâches** ciblées

Deux voies : un petit changement va droit au code, une idée floue passe par toutes les étapes.

<small>docs.bmad-method.org</small>

---

# Quatre temps

| Clarifier | Planifier | Construire et vérifier | Apprendre et ajuster |
|:---:|:---:|:---:|:---:|
| Une intention claire | Des histoires prêtes | Du code vérifié | Valider, fermer ou replanifier |

<br>

Aujourd'hui, nous parcourons les trois premiers.

---

# L'équipe et le party mode

| Mary | John | Sofia | Sally | Winston | Amelia |
|:---:|:---:|:---:|:---:|:---:|:---:|
| Analyse | Produit | Product Owner | UX | Architecture | Développement |

En option : **Murat** (tests), et d'autres modules.

**Party mode** : les agents se retrouvent dans une même conversation, se contredisent, et **vous pilotez**.
