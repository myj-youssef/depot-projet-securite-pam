# Mohammed · compter, restreindre et récupérer
Sur clone PRÊT, snapshot et sauvegarde disponibles, console admin ouverte et accord pour les essais sur pamlab-allow. Vérifier `bash scripts/diagnostic.sh`, `ls -ld /run/pamlab-tally`, `cat config/faillock.conf`. En cas d’absence de l’option conf= ou du dossier, arrêter et contacter Zidane.
```bash
sudo faillock --dir /run/pamlab-tally --user pamlab-allow
sudo pamtester pamlab pamlab-allow authenticate
```
Le secret correct doit réussir. Pour chaque commande pamtester, relever immédiatement `echo "$?"`. Utiliser le même service et la même VM pendant une série.
1. FL1 : relancer authenticate une fois avec une saisie erronée manuelle. Examiner le compteur avec la première commande. Tester le secret correct et vérifier la disparition des échecs valides. Photographier avant et après.
2. FL2 : saisir manuellement un secret erroné sur trois invocations distinctes en moins de 300 s. Après chacune, vérifier les entrées valides. Juste après la troisième, essayer le secret correct. Attendu : refus pendant les 120 s du verrou. Photographier le compteur et le refus horodatés. Ne pas automatiser les tentatives.
3. FL3 : attendre au moins 125 s après le verrou, sans nouvel essai, puis utiliser le secret correct et vérifier le compteur. Attendu : succès. Photographier les heures avant et après.
4. FL4 : reproduire FL2, puis après accord de l’opérateur, exécuter `sudo faillock --dir /run/pamlab-tally --user pamlab-allow --reset`. Vérifier le compteur puis le succès du secret correct avant le délai naturel. Photographier l’heure du reset et du succès.
Un compteur vide après erreur impose de vérifier le chemin, les droits, le groupe pamlab-users et la branche authfail. Un échec dès le premier essai peut signaler un secret périmé ou un ancien verrou. Si la durée a expiré avant la preuve, inscrire INCONCLUSIVE et refaire le cas depuis PRÊT. Le reset ciblé rétablit le compte du TP ; pour annuler toute la série, demander la restauration du clone PRÊT. Pour le retour initial, suivre REC du guide Zidane.
