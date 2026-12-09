# Git A3 · Contrôle des sauvegardes d'Inscriptions

- URL de notre dépôt GitHub public : https://github.com/Aryvox/A3-S4-INSCRIPTION-TP
- Participant 1 · Nom : DAUMAS · Prénom : Johan · Compte GitHub : Aryvox
- Participant 2 · Nom : DUFOUR · Prénom : Sullyvan · Compte GitHub : flosullysd-dev

## Partie 1 · Version figée à 11 h 50

### Q1 · Travail avec l'IA

**Johan (Aryvox) — contrôle**

J'ai demandé à une IA de modifier le script scripts/verifier-sauvegardes.sh afin d'ajouter le contrôle du service Inscriptions.

Contraintes données :
Conserver les trois arguments existants.
Accepter un quatrième argument facultatif pour le journal des restaurations.
Vérifier que la restauration concerne exactement le même identifiant que la sauvegarde.
Conserver le fonctionnement de Portail et Connexion.
J'ai corrigé la première proposition afin que le journal des restaurations soit réellement exploité.

Résultats des tests :
restaurations-ok.tsv : GO, code 0.
restaurations-absentes.tsv : STOP, code 1.
restaurations-echec.tsv : STOP, code 1.

**Sullyvan (flosullysd-dev) — tests**

- Consigne donnée et contrainte à préserver :
  J'ai demandé à Claude de m'aider à écrire les tests des trois cas de
  restauration d'Inscriptions. Contraintes : garder les verdicts attendus
  (ok → GO code 0, absentes → STOP code 1, echec → STOP code 1), reprendre
  la structure de tests/test-controle.sh et ne pas modifier les tests existants.

- Proposition retenue ou corrigée, test exécuté et résultat observé :
  J'ai retenu un test qui vérifie le code de sortie et le début de la ligne
  (^GO / ^STOP). Le script de Johan n'était pas encore terminé, donc je ne
  connaissais pas le message exact qu'il allait afficher ; le code de sortie
  et le mot GO ou STOP suffisent pour vérifier le verdict.
  Test exécuté : bash tests/test-restauration.sh
  - Sur la base 7b7c2e9 : le script affiche « Usage » et le test échoue dès
    le cas 1. Mon hypothèse était un échec au cas 2 : elle était fausse.
    J'ai compris que le script de base n'acceptait que 3 arguments : avec le
    4e (le journal des restaurations), il refusait de s'exécuter. Il fallait
    donc d'abord le changement de Johan pour pouvoir tester la restauration.
  - Sur la version réunie 498e485 : 3/3 OK, code 0.

### Q2 · Commits et pull request

- Aryvox · SHA 888d8bb « Ajoute le contrôle de restauration pour Inscriptions »,
  puis 2aae2bc « Corrige les messages de résultat des sauvegardes ».
- flosullysd-dev · SHA e103dda « Ajouter les tests de restauration pour
  Inscriptions » : création de tests/test-restauration.sh (27 lignes, 3 cas).
  J'ai mis les tests dans un commit séparé, car ils ne dépendent pas du
  script : j'ai pu lancer exactement les mêmes tests sur la base, puis sur la
  version de Johan, et comparer les résultats. Le LIVRABLE est dans un autre
  commit (c8e036e), car c'est un autre changement : chaque commit ne fait
  qu'une chose et se relit plus facilement.
- Lien de la pull request : https://github.com/Aryvox/A3-S4-INSCRIPTION-TP/pull/3
  (première PR de Johan : https://github.com/Aryvox/A3-S4-INSCRIPTION-TP/pull/1)
- Retour de revue de Sullyvan sur la PR #1 : bash tests/test-restauration.sh
  sur travail fusionné avec tests/restauration : 3/3 OK (GO / STOP / STOP) ;
  bash tests/test-controle.sh : code 1 (sur main 7b7c2e9 : code 0, 3 OK).
  Cause : le script affichait « GO : 2/2 contrôles OK (production) » au lieu de
  « sauvegardes » attendu par les tests existants (idem pour STOP). Corrigé
  dans 2aae2bc : sur la version réunie 498e485, test-controle.sh code 0 et
  test-restauration.sh code 0.
- Retour de revue de Johan sur la PR #3 : cas restaurations-absentes.tsv
  rejoué → STOP, code 1, « aucune restauration réussie pour INS-20261209-001 ».
  Conforme.

### Q3 · Décision de livraison

- SHA du code testé avant la rédaction de cette réponse : 84006e7 (main, après
  fusion de la PR #3)
- Commandes, journaux, verdicts et codes de sortie :
  - bash tests/test-controle.sh → 3 OK, code 0 (Portail et Connexion)
  - bash tests/test-restauration.sh → 3 OK, code 0
  - bash scripts/verifier-sauvegardes.sh config/services-production.txt
    journaux/nuit.tsv production journaux/<journal> :
    - restaurations-ok.tsv → « inscriptions : SAUVEGARDE OK ; RESTAURATION OK
      (INS-20261209-001) », GO : 3/3, code 0
    - restaurations-absentes.tsv → « aucune restauration réussie pour
      INS-20261209-001 », STOP : 2/3, code 1
    - restaurations-echec.tsv → « restauration ECHEC pour INS-20261209-001 »,
      STOP : 2/3, code 1
- Décision GO ou STOP et preuve éventuellement manquante :
  GO : avec restaurations-ok.tsv, la restauration a réussi pour le même
  identifiant que la sauvegarde de la nuit (INS-20261209-001), et les tests
  existants comme les nouveaux passent (code 0) sur 84006e7. Si la preuve
  manque, concerne un autre identifiant ou indique un échec, le contrôle
  donne bien STOP (code 1).
  Vérification suivante : la CI n'appelle le script qu'avec 3 arguments et ne
  lance pas test-restauration.sh ; il faudrait ajouter le 4e argument (le
  journal des restaurations) et le job tests/test-restauration.sh dans
<<<<<<< HEAD
  .gitlab-ci.yml, pour que ce contrôle soit fait automatiquement à chaque push.

  ## Partie 2 · Reprise de notre fonctionnalité

- Lien et SHA figé de livraison-matin
- Lien de notre branche incident, issue de livraison-matin

### Q4 · Hypothèse et reproduction

La sélection des preuves de restauration ne filtre peut-être pas correctement l'environnement. Le contrôle pourrait retenir une preuve de recette alors que la décision concerne la production.

Pour vérifier cette hypothèse, il faut comparer, pour le même identifiant de sauvegarde, les lignes de production et de recette dans journaux/restaurations-ticket.tsv.

- Hypothèse écrite avant édition
- Commande et résultat réellement observé sur la version du matin

### Q5 · Changement repris

- SHA du commit du matin concerné
- Diff ou explication précise du changement
- Pour chaque membre : changement réalisé et SHA de ses commits de reprise, si disponibles

### Q6 · Décision pour l’équipe de garde

- Résultat du ticket et du témoin sain
- Décision et preuve manquante, le cas échéant

Pour chaque membre, signer une observation, identifier la révision examinée, expliquer son effet sur la décision et proposer la prochaine vérification.

## Vérification finale

- [ ] Notre dépôt GitHub et ses branches s’ouvrent sans connexion.
- [ ] LIVRABLE.md est sur main avec les deux parties et les six réponses.
- [ ] Les SHA, la pull request et les résultats cités sont consultables.
- [ ] La branche du matin pointe toujours sur le SHA figé à 11 h 50.
- [ ] Le dépôt contient seulement des données fictives et des preuves du TP.
- [ ] J’ai envoyé le lien avant 12 h 50 et conservé la référence du formulaire.
=======
  .gitlab-ci.yml, pour que ce contrôle soit fait automatiquement à chaque push.
>>>>>>> origin/incident
**Sullyvan (flosullysd-dev)**
- Hypothèse (Q4) : le contrôle aurait retenu la restauration de recette (03:25,
  OK) au lieu de celle de production (03:00, ECHEC). Sur a7d4bd4, le ticket
  donnait déjà STOP (code 1) et le témoin GO (code 0) : hypothèse fausse, mais
  le rapport n'affichait pas l'environnement de la preuve.
- Commits (Q5) : 7959312 (journaux du ticket et du témoin), 82d5449 (fonction
  d'affichage de la preuve et son test), 63aed77 (vérification sur le ticket et
  le témoin). Le commit 4089bf2 contenait des marqueurs de conflit dans
  scripts/verifier-sauvegardes.sh : je les ai retirés dans aa927bd.
- Résultats (Q6) sur aa927bd : test-controle.sh et test-restauration.sh code 0 ;
  ticket → STOP code 1 (« preuve manquante en production, dernière restauration
  ECHEC à 03:00 ») ; témoin → GO code 0 (« environnement=production, restauration
  OK à 03:00 »). Décision : ne pas lancer la restauration d'Inscriptions en
  production, aucune restauration n'y a réussi pour INS-20261209-001.
  Reste à vérifier : tests/test-rapport.sh attend mon format de ligne
  « preuve », différent de celui retenu par Johan ; il faut harmoniser le format.