#!/usr/bin/env bash
set -u

if [[ $# -ne 1 || ! -r "$1" ]]; then
    printf 'Usage : bash %s JOURNAL\n' "$0" >&2
    exit 2
fi

awk -F '\t' '
    $4 == "OK" { succes++ }
    END { printf "%d lignes OK trouvées dans le journal\n", succes }
' "$1"
