#!/usr/bin/env bash
# Affiche la preuve retenue pour la décision de restauration.
# Usage : afficher_preuve VERDICT ENVIRONNEMENT IDENTIFIANT RAISON
afficher_preuve() {
    local verdict="$1" environnement="$2" identifiant="$3" raison="$4"
    printf 'preuve : %s | environnement %s | identifiant %s | %s\n' \
        "$verdict" "$environnement" "$identifiant" "$raison"
}