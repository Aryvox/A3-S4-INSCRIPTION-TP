# Git A3 · Contrôle des sauvegardes d’Inscriptions

- URL de notre dépôt GitHub public : https://github.com/Aryvox/A3-S4-INSCRIPTION-TP
- Participant 1 · Nom : DAUMAS · Prénom : Johan · Compte GitHub : Aryvox
- Participant 2 · Nom : DUFOUR · Prénom : Sullyvan · Compte GitHub : flosullysd-dev

## Partie 1 · Version figée à 11 h 50

### Q1 · Travail avec l’IA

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

- Consigne donnée et contrainte à préserver
- Proposition retenue ou corrigée, test exécuté et résultat observé

### Q2 · Commits et pull request


Commit réalisé :
Message : Ajoute le contrôle de restauration pour Inscriptions.

SHA : 888d8bb
Pull Request : (https://github.com/Aryvox/A3-S4-INSCRIPTION-TP/pull/1)

Retour de Revue : -bash tests/test-restauration.sh sur travail fusionné avec tests/restauration : true 3/3 OK (GO / STOP / STOP)

-bash tests/test-controle.sh : code 1 false (sur main 7b7c2e9 : code 0, 3 OK)
Cause : le script affiche « GO : 2/2 contrôles OK (production) » au lieu de « sauvegardes » attendu par les tests existants (idem pour STOP).

À faire : remettre « sauvegardes » dans les messages, et fusionner tests/restauration dans travail pour que mes tests soient dans la PR.

- Pour chaque membre : identifiant GitHub, SHA personnel, changement précis dans le diff et raison de ce découpage
- Lien de notre pull request
- Retour reçu ou contrôle réellement rejoué en revue

### Q3 · Décision de livraison

Branche : livraison-matin
SHA de la version : [À compléter]
Résultats observés :
restaurations-ok.tsv : [Résultat réellement obtenu]
restaurations-absentes.tsv : [Résultat réellement obtenu]
restaurations-echec.tsv : [Résultat réellement obtenu]

Décision : [GO ou STOP selon les résultats réellement observés].

- SHA du code testé avant la rédaction de cette réponse
- Commandes, journaux, verdicts et codes de sortie
- Décision GO ou STOP et preuve éventuellement manquante
