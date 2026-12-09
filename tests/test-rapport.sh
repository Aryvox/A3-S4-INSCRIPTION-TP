#!/usr/bin/env bash
set -eu

source scripts/rapport.sh

# Exemple GO : preuve réussie en production
resultat=$(afficher_preuve GO production INS-20261209-001 "restauration réussie")
printf '%s\n' "$resultat" | grep -Fxq 'preuve : GO | environnement production | identifiant INS-20261209-001 | restauration réussie'
printf 'OK : le rapport GO affiche environnement et identifiant.\n'

# Exemple STOP : la preuve de production indique un échec
resultat=$(afficher_preuve STOP production INS-20261209-001 "restauration ECHEC en production")
printf '%s\n' "$resultat" | grep -Fxq 'preuve : STOP | environnement production | identifiant INS-20261209-001 | restauration ECHEC en production'
printf 'OK : le rapport STOP affiche environnement, identifiant et raison.\n'

# Ticket : la recette OK ne doit pas compter -> STOP avec la preuve de production
code=0
resultat=$(bash scripts/verifier-sauvegardes.sh config/services-production.txt journaux/nuit.tsv production journaux/restaurations-ticket.tsv) || code=$?
[[ "$code" -eq 1 ]]
printf '%s\n' "$resultat" | grep -Fxq 'preuve : STOP | environnement production | identifiant INS-20261209-001 | restauration ECHEC en production'
printf 'OK : le ticket donne STOP avec la preuve de production.\n'

# Témoin : restauration réussie en production -> GO
code=0
resultat=$(bash scripts/verifier-sauvegardes.sh config/services-production.txt journaux/nuit.tsv production journaux/restaurations-temoin.tsv) || code=$?
[[ "$code" -eq 0 ]]
printf '%s\n' "$resultat" | grep -Fxq 'preuve : GO | environnement production | identifiant INS-20261209-001 | restauration réussie en production'
printf 'OK : le témoin donne GO avec la preuve de production.\n'