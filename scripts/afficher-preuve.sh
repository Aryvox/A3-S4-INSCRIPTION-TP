#!/usr/bin/env bash
# Affichage de la preuve de restauration retenue par le contrôle.
# À charger avec : source scripts/afficher-preuve.sh
#
# afficher_preuve VERDICT ENVIRONNEMENT IDENTIFIANT RAISON
#   VERDICT        GO ou STOP
#   ENVIRONNEMENT  environnement de la preuve retenue (ou demandé si aucune)
#   IDENTIFIANT    identifiant de la sauvegarde ; vide si inconnu
#   RAISON         explication courte du verdict
afficher_preuve() {
    local verdict=$1 environnement=$2 identifiant=$3 raison=$4

    if [[ "$verdict" == "GO" ]]; then
        printf 'preuve : GO | environnement=%s | identifiant=%s | %s\n' \
            "$environnement" "$identifiant" "$raison"
    else
        printf 'preuve : STOP | preuve manquante en %s | identifiant=%s | %s\n' \
            "$environnement" "${identifiant:-inconnu}" "$raison"
    fi
}