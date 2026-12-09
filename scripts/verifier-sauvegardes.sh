#!/usr/bin/env bash
set -u

if [[ $# -lt 3 || $# -gt 4 ]]; then
    printf 'Usage : bash %s INVENTAIRE JOURNAL ENVIRONNEMENT [JOURNAL_RESTAURATIONS]\n' "$0" >&2
    exit 2
fi

inventaire=$1
journal=$2
environnement=$3
journal_restaurations=${4:-}
if [[ -n "$journal_restaurations" && ! -r "$journal_restaurations" ]]; then
    printf 'Journal des restaurations illisible.\n' >&2
    exit 2
fi


awk -F '\t' \
    -v environnement="$environnement" \
    -v journal_restaurations="$journal_restaurations" '
    FILENAME == ARGV[1] {
        service = tolower($0)
        if (service != "" && !(service in attendu)) {
            attendu[service] = 1
            ordre[++nombre] = service
        }
        next
    }

    FILENAME == ARGV[2] {
        if ($3 in attendu && $2 == environnement) {
            if (!($3 in heure) || $1 >= heure[$3]) {
                heure[$3] = $1
                statut[$3] = $4
                identifiant[$3] = $5
            }
        }
        next
    }

    END {
        if (nombre == 0) {
            print "Inventaire vide." > "/dev/stderr"
            exit 2
        }

        # Lecture des preuves de restauration
        if (journal_restaurations != "") {
            while ((getline ligne < journal_restaurations) > 0) {
                split(ligne, champ, FS)

                if (champ[2] == environnement &&
                    tolower(champ[3]) == "inscriptions") {

                    id = champ[4]

                    if (!(id in restauration_heure) ||
                        champ[1] >= restauration_heure[id]) {
                        restauration_heure[id] = champ[1]
                        restauration_statut[id] = champ[5]
                    }
                }
            }
            close(journal_restaurations)
        }

        succes = 0

        for (i = 1; i <= nombre; i++) {
            service = ordre[i]

            if (!(service in statut)) {
                printf "%s : ABSENT\n", service
                continue
            }

            if (statut[service] != "OK") {
                printf "%s : %s (%s)\n", service, statut[service], heure[service]
                continue
            }

            if (service == "inscriptions") {
                id = identifiant[service]

                if (id == "") {
                    printf "inscriptions : STOP - identifiant de sauvegarde absent\n"
                    continue
                }

                if (!(id in restauration_statut)) {
                    printf "inscriptions : STOP - aucune restauration réussie pour %s\n", id
                    continue
                }

                if (restauration_statut[id] != "OK") {
                    printf "inscriptions : STOP - restauration %s pour %s\n", restauration_statut[id], id
                    continue
                }

                printf "inscriptions : SAUVEGARDE OK ; RESTAURATION OK (%s)\n", id
                succes++
                continue
            }

            printf "%s : OK (%s)\n", service, heure[service]
            succes++
        }

        printf "%s : %d/%d sauvegardes OK (%s)\n",
            succes == nombre ? "GO" : "STOP", succes, nombre, environnement

        exit (succes == nombre ? 0 : 1)
    }
' "$inventaire" "$journal"