#!/usr/bin/env bash
set -eu

controle=scripts/verifier-sauvegardes.sh
inventaire=tests/fixtures/services-initial.txt

resultat=$(bash "$controle" "$inventaire" tests/fixtures/production-ok.tsv production)
printf '%s\n' "$resultat" | grep -Fxq 'GO : 2/2 sauvegardes OK (production)'
printf 'OK : les deux sauvegardes attendues sont présentes.\n'

code=0
resultat=$(bash "$controle" "$inventaire" tests/fixtures/production-incomplete.tsv production) || code=$?
[[ "$code" -eq 1 ]]
printf '%s\n' "$resultat" | grep -Fxq 'connexion : ABSENT'
printf '%s\n' "$resultat" | grep -Fxq 'STOP : 1/2 sauvegardes OK (production)'
printf 'OK : un service absent déclenche STOP.\n'

code=0
resultat=$(bash "$controle" "$inventaire" tests/fixtures/production-echec.tsv production) || code=$?
[[ "$code" -eq 1 ]]
printf '%s\n' "$resultat" | grep -Fxq 'connexion : ECHEC (01:07)'
printf '%s\n' "$resultat" | grep -Fxq 'STOP : 1/2 sauvegardes OK (production)'
printf 'OK : le dernier échec du service déclenche STOP.\n'
