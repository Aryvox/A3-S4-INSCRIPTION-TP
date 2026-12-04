# Contrôle des sauvegardes

Ce dépôt contient le contrôle des sauvegardes des services Linux du campus.
Les services, identifiants et journaux sont fictifs. Lancer les commandes
depuis la racine du dépôt, dans Git Bash sous Windows.

- `config/services-production.txt` liste un identifiant de service par ligne.
- `journaux/` contient les résultats d’exploitation de l’exercice.
- `scripts/` contient les scripts de l’équipe.
- `tests/test-controle.sh` rejoue les contrôles historiques.
- `.gitlab-ci.yml` configure les commandes effectivement lancées dans le pipeline.

Les contrôles historiques emploient leurs propres données, dans `tests/fixtures/`.
Le rapport historique renvoie le code 0 si tous les services attendus sont OK,
1 si un service manque ou échoue et 2 en cas d’erreur d’utilisation ou de lecture.

## Lire le journal des sauvegardes

Le journal est un TSV sans en-tête, séparé par des tabulations. Les colonnes
sont, dans l’ordre, heure au format HH:MM, environnement, service, statut
(`OK` ou `ECHEC`), puis identifiant de la sauvegarde. Les heures concernent la
même nuit. Les lignes ne sont pas forcément classées par heure.

## Lire les journaux des restaurations

Ce sont des TSV sans en-tête. Les cinq colonnes sont, dans l’ordre, heure au
format HH:MM, environnement, service, identifiant de sauvegarde, statut
(`OK` ou `ECHEC`). L’identifiant se lit dans le journal des sauvegardes.

Les trois journaux d’exemple sont indépendants. Chacun représente un état à
utiliser séparément pour vérifier le contrôle ajouté pendant le TP.
