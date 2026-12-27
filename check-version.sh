#!/bin/sh
# REQ-29 : le numéro de version du jeu (index.html) doit être identique à celui du cache (sw.js).
# Usage : ./check-version.sh [dossier]   (par défaut : le dossier courant)
d="${1:-.}"
jeu=$(sed -n "s/^[[:space:]]*version: '\([^']*\)'.*/\1/p" "$d/index.html" | head -1)
cache=$(sed -n "s/^const CACHE = PREFIX + 'v\([^']*\)';.*/\1/p" "$d/sw.js" | head -1)
if [ -z "$jeu" ] || [ -z "$cache" ]; then echo "ERREUR ($d) : version introuvable (jeu='$jeu', cache='$cache')"; exit 2; fi
if [ "$jeu" != "$cache" ]; then echo "ERREUR ($d) : le jeu est en $jeu mais le cache en $cache"; exit 1; fi
echo "OK ($d) : version $jeu"
