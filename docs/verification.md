# Vérification hors VM
Les contrôles suivants ont été exécutés dans l’espace de préparation. Ils n’appellent pas PAM.
```bash
bash -n scripts/diagnostic.sh
bash -n scripts/audit.sh
bash scripts/audit.sh fichier <(printf '%s\n' 'pam_access(pamlab:account) fixture' 'pam_unix(pamlab:auth) fixture' 'pam_unix(sudo:auth) fixture')
git diff --cached --check
```
La syntaxe Bash passe. Le cas synthétique donne auth=1 account=1 password=0 ; la ligne sudo est écartée. L’entrée est fabriquée uniquement pour tester le parseur. Revue statique manuelle : chemin success=1 vers authsucc ; authfail termine en erreur ; compteurs configurés et inspectés au même emplacement ; accessfile dédié ; jeton validé transmis à pam_unix. Les outils de lecture ne provisionnent aucune configuration. Aucune certification par un analyseur PAM.
La matrice a 13 identifiants uniques et 13 cas NOT RUN, sans résultat observé ni preuve renseignée. Le DOCX a été exporté en PDF (16 pages) et le PowerPoint rendu pour contrôle (11 diapositives). Vérifier les fichiers édités avec LibreOffice et réexporter le PDF après intégration des preuves. Pour refaire les diagrammes, utiliser `dot -Tsvg docs/architecture.dot -o docs/architecture.svg` et la même commande avec lockout.
La phase VM utilise exclusivement les procédures guides/. Une lecture correcte du graphe n’établit ni la disponibilité effective d’un module sur le clone ni un verdict de sécurité.
