# Marouane · autorisation et audit
Depuis un clone PRÊT avec instantané, sauvegarde, accord de test et console admin ouverte, lancer `bash scripts/diagnostic.sh`. Vérifier `id pamlab-deny`, `id pamlab-allow` et `cat /etc/security/pamlab/access.conf`. Les deux comptes appartiennent au groupe du lab.
```bash
debut=$(date --iso-8601=seconds)
sudo pamtester pamlab pamlab-allow authenticate acct_mgmt
echo "$?"
sudo pamtester pamlab pamlab-deny authenticate
echo "$?"
sudo pamtester pamlab pamlab-deny authenticate acct_mgmt
echo "$?"
sudo bash scripts/audit.sh journal "$debut"
```
Saisir le secret correct du compte nommé à chaque invite. AC1 attend un succès complet. AC2 attend un succès d’authentification seul puis un refus de compte pour le même utilisateur dans le troisième appel. Capturer les étapes, codes et heures séparément. Un refus avant la phase account ne prouve pas la règle d’accès.
Pour AU1, inspecter localement `sudo journalctl --since "$debut" --no-pager -o short-iso | grep -F '(pamlab:'`. Si rsyslog fournit /var/log/auth.log, essayer `sudo bash scripts/audit.sh fichier /var/log/auth.log`. Le mode fichier compte le fichier entier, pas seulement la fenêtre du test. Repérer localement un événement comportant le service, la phase et un refus correspondant à AC2. Fournir une transcription expurgée de cet événement avec heure et ID ; les compteurs seuls ne prouvent pas un verdict. Ne pas diffuser le journal brut. En cas d’absence, vérifier droits, horloge, période, backend et rotation ; marquer AU1 INCONCLUSIVE en l’absence de corrélation.
Si les deux comptes passent, vérifier que acct_mgmt a bien été demandé, l’ordre des règles et accessfile. Examiner les restrictions de pam_unix si les deux échouent. Le service ne crée aucune session interactive. Après accord, restaurer le clone PRÊT pour annuler compteurs et manipulations ; utiliser la procédure REC de Zidane pour retirer le lab.
