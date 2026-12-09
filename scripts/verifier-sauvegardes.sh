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


<<<<<<< HEAD
sortie=$(awk -F '\t' \
=======
awk -F '\t' \
>>>>>>> origin/incident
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
<<<<<<< HEAD
        p_verdict = ""
=======
>>>>>>> origin/incident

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
<<<<<<< HEAD
                    p_verdict = "STOP"; p_id = ""
                    p_raison = "identifiant de sauvegarde absent"
=======
>>>>>>> origin/incident
                    continue
                }

                if (!(id in restauration_statut)) {
                    printf "inscriptions : STOP - aucune restauration réussie pour %s\n", id
<<<<<<< HEAD
                    p_verdict = "STOP"; p_id = id
                    p_raison = "aucune restauration de cet identifiant en " environnement
=======
>>>>>>> origin/incident
                    continue
                }

                if (restauration_statut[id] != "OK") {
                    printf "inscriptions : STOP - restauration %s pour %s\n", restauration_statut[id], id
<<<<<<< HEAD
                    p_verdict = "STOP"; p_id = id
                    p_raison = "dernière restauration " restauration_statut[id] " à " restauration_heure[id]
=======
>>>>>>> origin/incident
                    continue
                }

                printf "inscriptions : SAUVEGARDE OK ; RESTAURATION OK (%s)\n", id
<<<<<<< HEAD
                p_verdict = "GO"; p_id = id
                p_raison = "restauration OK à " restauration_heure[id]
=======
>>>>>>> origin/incident
                succes++
                continue
            }

            printf "%s : OK (%s)\n", service, heure[service]
            succes++
        }

        printf "%s : %d/%d sauvegardes OK (%s)\n",
            succes == nombre ? "GO" : "STOP", succes, nombre, environnement

<<<<<<< HEAD
        # Sans journal de restaurations ou sans ligne Inscriptions OK : pas de preuve.
        if (journal_restaurations != "" && p_verdict == "") {
            p_verdict = "STOP"; p_id = ""
            p_raison = "inscriptions absent ou sauvegarde en échec"
        }
        if (p_verdict != "")
            printf "@@PREUVE\037%s\037%s\037%s\037%s\n", p_verdict, environnement, p_id, p_raison

        exit (succes == nombre ? 0 : 1)
    }
' "$inventaire" "$journal")
code=$?

# Séparateur \037 (et non tabulation : une tabulation vide serait fusionnée).
# La ligne @@PREUVE transmet quatre valeurs : verdict, environnement,
# identifiant, raison. Elle n'est pas affichée telle quelle.
preuve=
while IFS= read -r ligne; do
    if [[ "$ligne" == @@PREUVE$'\037'* ]]; then
        preuve=$ligne
    else
        printf '%s\n' "$ligne"
    fi
done <<< "$sortie"

if [[ -n "$preuve" ]]; then
    IFS=$'\037' read -r _ p_verdict p_env p_id p_raison <<< "$preuve"
    # shellcheck source=afficher-preuve.sh
    source "$(dirname "${BASH_SOURCE[0]}")/afficher-preuve.sh"
    afficher_preuve "$p_verdict" "$p_env" "$p_id" "$p_raison"
fi

exit "$code"
=======
        exit (succes == nombre ? 0 : 1)
    }
' "$inventaire" "$journal"
>>>>>>> origin/incident
