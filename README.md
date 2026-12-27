# Lueur d'Amanite

> Défends la forêt de l'invasion des amanites avec une luciole.

Un Space Invaders en forêt après la pluie, jouable au pouce sur téléphone et installable comme application (PWA). Il a été construit de l'idée au code avec [BMAD](https://github.com/bmad-code-org/BMAD-METHOD) et une équipe d'agents IA, pour tester l'atelier « De l'idée au jeu rétro » proposé à Devoxx France.

**Jouer : <https://darken33.github.io/lueur-d-amanite/>**

## Comment jouer

- Pose un pouce n'importe où sur l'écran et glisse : la luciole bouge du même écart que ton doigt, à l'horizontale.
- Elle tire toute seule, une goutte de lumière à la fois. Elle retire 150 ms après que la goutte a touché une amanite ou quitté l'écran, donc un tir raté te ralentit.
- Les amanites avancent en vague, descendent d'une ligne à chaque bord et accélèrent quand tu en élimines. Une ligne plus haute rapporte plus : 10, 20 ou 30 points.
- Les amanites lâchent des spores, de la poussière gris-ocre qui tombe tout droit. Chaque spore qui touche la luciole lui retire un niveau de lueur : son halo rétrécit et s'assombrit, et les trois points sous le score se vident. Un court clignotement la protège après un coup.
- Quatre feuilles protègent la luciole : une spore qui tombe dessus s'arrête et abîme la feuille, qui jaunit, se troue puis disparaît au bout de trois coups. Tes gouttes de lumière les traversent sans les abîmer, mais les amanites qui descendent les écrasent. Elles reviennent intactes à chaque vague et à chaque partie.
- De temps en temps, une phalène traverse le haut de l'écran, attirée par ta lumière. Si une goutte la touche, tu gagnes 50, 100 ou 150 points. Elle ne fait aucun mal et ne rend pas de lueur.
- Tu perds quand une amanite franchit la ligne du bas, juste au-dessus de la luciole, ou quand la luciole n'a plus de lueur. La lueur s'éteint, et un bouton Rejouer apparaît.
- Quand l'appli passe en arrière-plan, la partie se met en pause. Touche l'écran pour reprendre.

## Installer sur un téléphone

Ouvre l'adresse ci-dessus, puis utilise « Ajouter à l'écran d'accueil » (ou « Installer l'application ») dans le menu du navigateur. Une fois installé, le jeu se lance sans réseau.

## Contenu du dépôt

| Fichier | Rôle |
|---|---|
| [index.html](index.html) | Le jeu : un seul fichier, un canvas, aucune dépendance, aucune étape de build |
| [manifest.webmanifest](manifest.webmanifest), [icon-192.png](icon-192.png), [icon-512.png](icon-512.png) | L'installation en PWA |
| [sw.js](sw.js) | Le service worker : cache d'abord, pour jouer hors ligne |
| [_bmad-output/](_bmad-output/) | Le brief, la spécification, le résultat du build et les souvenirs HTML de chaque étape |
| [chrono.md](chrono.md) | Le temps passé à chaque phase de l'atelier |

## Lancer en local

```bash
python3 -m http.server 8000
```

Ouvre <http://localhost:8000>. Le service worker et l'installation demandent `localhost` ou https.

## Régler le jeu

Toutes les valeurs de réglage sont dans le bloc `CONFIG`, en haut du script de [index.html](index.html) : délai entre deux tirs, vitesse de la goutte, pas de la vague, accélération, points, couleurs.

- Pour afficher la version et les images par seconde, mets `debug: true`.
- Quand tu publies une modification, change `version` dans [index.html](index.html) et le nom du cache dans [sw.js](sw.js). Sinon un navigateur garde l'ancienne version en cache. Lance `./check-version.sh` pour vérifier que les deux sont identiques : la publication échoue sinon.

## La méthode

Le jeu suit un cycle court, où la spécification reste la source de vérité :

1. **Party mode :** une table ronde d'agents fait mûrir l'idée. Elle produit le [brief](_bmad-output/lueur-d-amanite-brief.md).
2. **Spécification :** le PM (John) transforme le brief en exigences vérifiables à la main. Voir la [spec](_bmad-output/prd-epic-lueur-d-amanite/prd-epic-lueur-d-amanite.md) : 28 exigences, 3 histoires.
3. **Table ronde architecture, UX et tests :** elle comble ce que la spec ne voyait pas (toucher relatif, portrait, visuels dessinés en code).
4. **Code :** le développeur (Amelia) construit à partir de la spec. Le [résultat du build](_bmad-output/prd-epic-lueur-d-amanite/prd-epic-lueur-d-amanite-result.md) relie chaque exigence à sa preuve.

Deux règles de jeu sont nées d'un test dans le navigateur, et chacune est d'abord passée par la spec :

- Un tir à cadence fixe permettait de gagner sans bouger, en se plaçant au bon endroit. La cadence fixe est devenue une seule goutte à l'écran.
- Le pas de la vague a été resserré pour qu'une luciole immobile perde presque toujours.

## À finir chez soi

Idées laissées en options, pour aller plus loin :

- des boucliers qui s'érodent ;
- le son (un écran de démarrage règle déjà le blocage des navigateurs mobiles) ;
- une soucoupe bonus ;
- des amanites qui répondent par des spores ;
- un script de test automatique du jeu.

Il reste un trou connu : à certaines positions, la goutte passe toujours entre les colonnes, et une luciole immobile survit plus longtemps qu'ailleurs. C'est une bonne piste de réglage.

## État de la vérification

La plupart des exigences ont été vérifiées dans un navigateur de bureau simulant un téléphone (27 contrôles automatiques). Le [résultat du build](_bmad-output/prd-epic-lueur-d-amanite/prd-epic-lueur-d-amanite-result.md) donne le détail, y compris ce qui n'a pas de test dédié. L'installation et le ressenti du toucher restent à confirmer sur un vrai téléphone.
