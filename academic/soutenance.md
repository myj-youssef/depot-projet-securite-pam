# Soutenance · scénario de 8 minutes
Préparer le clone de démonstration après la répétition, contrôler les secrets en privé et l’heure de la VM. Garder les fiches de preuves expurgées disponibles en cas d’aléa. Une capture issue d’un essai antérieur porte sa date et son ID. Employer le futur pour tout cas NOT RUN.
## Texte et gestes par intervenant
**Zidane · 0:00–1:00, diapositives 1–3.** « Nous cherchons à expliquer pourquoi un utilisateur qui connaît son mot de passe peut recevoir un refus. Le client demande à PAM une opération pour le service pamlab. Voici la pile installée dans notre clone. » Montrer `cat /etc/pam.d/pamlab`, la version et l’identifiant de PRÊT. Indiquer le périmètre des profils communs après installation des paquets.
**Youssef · 1:00–3:00, diapositive 4.** « Je modifie le secret du compte de test. La première ligne de qualité examine le nouveau jeton. Le module suivant le reçoit avec use_authtok. » Exécuter PW1 puis PW2 selon le guide. Masquer les saisies et confirmer le secret actif. Si le temps manque, montrer la preuve datée de PW2 et annoncer que la démonstration live porte sur PW1.
**Mohammed · 3:00–5:00, diapositives 5 et 9.** « Une série interrompue par un succès peut être distinguée d’une série de trois échecs. Je vais lire le compteur propre au service. » Sur son clone avec deux échecs manuels préparés et annoncés, effectuer la troisième tentative, montrer FL2, puis FL4 avec accord. Pour FL3, utiliser la preuve horodatée de la répétition si elle existe. Expliquer à quel moment authsucc est atteint.
**Marouane · 5:00–7:00, diapositives 6–7.** « Je garde le même compte refusé et le même secret. Seule la liste d’opérations change. » Exécuter AC2. Montrer la ligne expurgée de AU1 et localiser la phase account. Si aucune trace exploitable n’existe, dire que le code de retour a été observé mais que l’attribution par journal reste indéterminée.
**Zidane · 7:00–8:00, diapositives 8, 10–11.** « Les preuves couvrent les cas suivants… » Lire les statuts réellement relus. Expliquer le contrôle de la restauration et nommer une limite. Distribuer les paroles sans attribuer de tests avant leur réalisation.
## Questions probables du professeur
| Question | Réponse |
|---|---|
| Pourquoi un bon secret peut-il être refusé ? | Un verrou actif peut arrêter auth avant la vérification. Une vérification réussie peut aussi être suivie d’un refus dans account. |
| Quelle différence entre required et requisite ? | required conserve l’échec et permet généralement la poursuite de la pile ; requisite peut rendre l’échec immédiatement. |
| Pourquoi success=1 ? | Un succès de pam_unix saute la seule ligne authfail et atteint authsucc. L’ordre est partie intégrante du contrôle. |
| Pourquoi tester le secret après chauthtok ? | Le code du changement rapporte une décision. L’authentification ultérieure vérifie quel jeton est utilisable. |
| Que change le pilote lancé avec sudo ? | Il peut gérer le compte dédié. enforce_for_root rend la politique qualitative contraignante ; root peut ne pas fournir l’ancien secret. |
| Est-ce que trois lignes de journal prouvent trois essais ? | Une opération peut produire plusieurs événements, ou rester silencieuse. Le compteur et le journal apportent des informations différentes. |
| Le verrou s’applique-t-il à SSH ? | Le protocole vise le service pamlab et son répertoire de compteurs. Vérifier SSH demanderait d’étudier sa propre pile. |
| Que se passe-t-il après un redémarrage ? | /run est volatil ; vérifier le répertoire et le recréer avant reprise. Une perte de compteurs change les préconditions. |
| Pourquoi deux instantanés ? | PRÊT reproduit l’état expérimental ; AVANT-PAM permet d’annuler aussi les installations et créations de comptes. |
| Quelle est la contribution des étudiants ? | Présenter les fiches signées, observations, explications et revues réalisées. Identifier la rédaction et la préparation assistées par IA. |
## Checklist de dépôt final
- [ ] Cible GitHub et compte vérifiés ; branche relue, accord de publication, aucun secret ni sauvegarde dans le diff.
- [ ] ENV et CFG documentés ; copies conformes et modifications de paquets expliquées.
- [ ] Matrice avec résultats réellement observés, références de preuves et motifs des cas non concluants.
- [ ] INT et REC effectivement exécutés ou limites explicitement annoncées.
- [ ] Rapport DOCX mis à jour, PDF réexporté, sommaire et références contrôlés.
- [ ] Diapositive des résultats mise à jour, captures expurgées, temps de parole répété et attribution vérifiée.
- [ ] Autre étudiant capable de reproduire la démonstration depuis PRÊT.
