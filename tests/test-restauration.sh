#!/usr/bin/env bash
set -eu

controle=scripts/verifier-sauvegardes.sh
services=config/services-production.txt
journal=journaux/nuit.tsv

# Cas 1 : preuve réussie pour le bon identifiant -> GO
code=0
resultat=$(bash "$controle" "$services" "$journal" production journaux/restaurations-ok.tsv) || code=$?
[[ "$code" -eq 0 ]]
printf '%s\n' "$resultat" | grep -q '^GO'
printf 'OK : restauration réussie du bon identifiant -> GO.\n'

# Cas 2 : aucune preuve pour cet identifiant -> STOP
code=0
resultat=$(bash "$controle" "$services" "$journal" production journaux/restaurations-absentes.tsv) || code=$?
[[ "$code" -eq 1 ]]
printf '%s\n' "$resultat" | grep -q '^STOP'
printf 'OK : restauration d un autre identifiant -> STOP.\n'

# Cas 3 : essai de restauration échoué -> STOP
code=0
resultat=$(bash "$controle" "$services" "$journal" production journaux/restaurations-echec.tsv) || code=$?
[[ "$code" -eq 1 ]]
printf '%s\n' "$resultat" | grep -q '^STOP'
printf 'OK : restauration échouée -> STOP.\n'