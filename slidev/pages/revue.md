# Chez moi : la revue de code

**27 contrôles automatiques au vert.**

Et pourtant, sur iOS 15 et avant : écran de fin figé, **impossible de rejouer**.

Invisible sur mon téléphone récent.

> Un test ne prouve que ce qu'il vérifie.

---

# Le trou était dans la spec

- **REQ-14 :** défaite quand une amanite **touche la luciole**
- **REQ-15 :** défaite quand une amanite **franchit la ligne**, placée au-dessus de la luciole

La ligne est toujours franchie avant le contact : REQ-14 ne se déclenche **jamais seule**.

> Une règle écrite n'est pas une règle jouable.
