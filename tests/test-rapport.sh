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