#!/usr/bin/env bash
set -eu

# Sélection de la preuve par environnement + affichage de la preuve retenue.
controle=scripts/verifier-sauvegardes.sh
inventaire=tests/fixtures/services-restauration.txt
nuit=tests/fixtures/nuit-restauration.tsv
id=INS-20261209-001

lancer() { # $1 = journal des restaurations ; remplit $resultat et $code
    code=0
    resultat=$(bash "$controle" "$inventaire" "$nuit" production "$1") || code=$?
}
contient() { printf '%s\n' "$resultat" | grep -Fxq "$1"; }

# 1. Fonction d'affichage seule : un exemple GO, un exemple STOP.
source scripts/afficher-preuve.sh
[[ $(afficher_preuve GO production "$id" 'restauration OK à 03:06') == \
   "preuve : GO | environnement=production | identifiant=$id | restauration OK à 03:06" ]]
[[ $(afficher_preuve STOP production "$id" 'aucune restauration') == \
   "preuve : STOP | preuve manquante en production | identifiant=$id | aucune restauration" ]]
printf 'OK : afficher_preuve rend GO et STOP.\n'

# 2. Une restauration OK en recette ne valide pas la production (même plus récente).
lancer tests/fixtures/restaurations-ticket-simule.tsv
[[ "$code" -eq 1 ]]
contient "inscriptions : STOP - restauration ECHEC pour $id"
contient "preuve : STOP | preuve manquante en production | identifiant=$id | dernière restauration ECHEC à 03:06"
printf 'OK : production ECHEC + recette OK donne STOP.\n'

# 3. Seule une ligne de recette existe : aucune preuve de production.
lancer tests/fixtures/restaurations-recette-seule.tsv
[[ "$code" -eq 1 ]]
contient "inscriptions : STOP - aucune restauration réussie pour $id"
contient "preuve : STOP | preuve manquante en production | identifiant=$id | aucune restauration de cet identifiant en production"
printf 'OK : recette seule donne STOP.\n'

# 4. Témoin sain : preuve de production OK, recette ECHEC ignorée.
lancer tests/fixtures/restaurations-temoin-simule.tsv
[[ "$code" -eq 0 ]]
contient 'GO : 3/3 sauvegardes OK (production)'
contient "preuve : GO | environnement=production | identifiant=$id | restauration OK à 03:06"
printf 'OK : preuve de production OK donne GO.\n'