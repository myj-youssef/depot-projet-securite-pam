# Zidane · préparer, intégrer et restaurer
Depuis la racine du dépôt sur une VM Ubuntu 24.04 LTS jetable, ouvrir deux consoles locales. Garder la console administrative ouverte. Vérifier que l’hyperviseur permet d’accéder à la console hors réseau. Prendre un instantané nommé AVANT-PAM et noter son heure. Chaque clone possède son propre instantané. Relever la décision explicite de l’opérateur avant les étapes privilégiées ci-dessous. Arrêter à la première erreur.
## État initial
Exécuter `cat /etc/os-release`, `systemd-detect-virt --vm`, `bash scripts/diagnostic.sh`. Photographier la version et les paquets manquants (ENV). En console admin, créer une sauvegarde privée hors du dépôt avant toute installation :
```bash
sudo mktemp -d /root/pamlab-XXXXXXXX
```
Recopier le chemin retourné dans B, dans cette même console :
```bash
read -r -p 'Dossier de sauvegarde créé : ' B
sudo cp -a /etc/pam.d /etc/security "$B/"
sudo sha256sum /etc/pam.d/common-* | sudo tee "$B/common.before" >/dev/null
apt-cache policy pamtester libpam-pwquality libpam-modules libpam-modules-bin
apt-get -s install pamtester libpam-pwquality libpam-modules libpam-modules-bin
```
Examiner la simulation. Si la liste est cohérente et l’installation approuvée, exécuter `sudo apt-get install pamtester libpam-pwquality libpam-modules libpam-modules-bin`. Un profil fourni par un paquet peut modifier common-password. Contrôler `sudo diff -ru "$B/pam.d" /etc/pam.d` et expliquer chaque différence. Si elle est inattendue, arrêter et restaurer AVANT-PAM. Aucune édition manuelle des common-*.
Relancer le diagnostic ; consulter `man pam_faillock`, `man faillock.conf`, `man pam_pwquality`, `man pam_access`, `man pam_succeed_if` et `man pamtester`. Vérifier conf=, dir, preauth/authfail/authsucc, enforce_for_root, use_authtok, accessfile et les trois opérations utilisées. Si une option manque, marquer BLOCKED. Ne pas improviser un autre module.
## Provisionnement · dans la VM approuvée uniquement
Vérifier chaque nom avec `getent passwd pamlab-allow`, `getent passwd pamlab-deny` et `getent group pamlab-users`. Si une entrée existe, arrêter et repartir d’un clone propre. Vérifier que les trois destinations /etc/pam.d/pamlab, /etc/security/pamlab et /run/pamlab-tally sont absentes, y compris les liens symboliques. Les commandes suivantes sont individuelles ; interrompre à la première anomalie.
```bash
sudo groupadd pamlab-users
sudo adduser pamlab-allow
sudo adduser pamlab-deny
sudo adduser pamlab-allow pamlab-users
sudo adduser pamlab-deny pamlab-users
id pamlab-allow
id pamlab-deny
```
Saisir les secrets uniques aux invites masquées. Vérifier que les groupes sont limités aux groupes personnels, ordinaires et pamlab-users. Exclure sudo, adm, lxd et docker. Vérifier les droits effectifs avec `sudo -l -U pamlab-allow` et `sudo -l -U pamlab-deny`. Les deux comptes doivent être sans délégation. Examiner chaque fichier de config/ avant copie.
```bash
sudo mkdir -m 0755 /etc/security/pamlab
sudo mkdir -m 0755 /run/pamlab-tally
sudo install -o root -g root -m 0644 config/access.conf config/faillock.conf /etc/security/pamlab/
sudo sh -c 'set -C; umask 022; cat > /etc/pam.d/pamlab' < config/pamlab
sudo diff -u config/pamlab /etc/pam.d/pamlab
sudo diff -u config/access.conf /etc/security/pamlab/access.conf
sudo diff -u config/faillock.conf /etc/security/pamlab/faillock.conf
```
Le dossier /run est volatil. Après redémarrage, vérifier les destinations et recréer uniquement le dossier absent avant les essais. Ne jamais réutiliser le répertoire des compteurs du système. Photographier la comparaison et les droits (CFG). Prendre un second instantané PRÊT, après sauvegarde et contrôle, puis distribuer des clones isolés. Conserver le compte admin et les secrets dans la VM.
## Intégration
Sur un clone PRÊT, appliquer les guides Youssef, Mohammed puis Marouane dans cet ordre avec le nouveau secret local. Exécuter `sudo pamtester pamlab pamlab-allow authenticate acct_mgmt`. Capturer l’ID INT, l’heure, le code retour et le commit. Vérifier une nouvelle connexion admin en console sans fermer la session de secours.
## Retour arrière et incident
En cas de blocage, cesser les essais. Conserver uniquement la preuve expurgée hors VM. Depuis l’hyperviseur, arrêter le clone et, après accord de son propriétaire, restaurer AVANT-PAM. Cette action annule aussi les paquets, comptes, secrets et modifications postérieurs. Redémarrer par la console et vérifier la connexion admin, `test ! -e /etc/pam.d/pamlab`, `getent passwd pamlab-allow` (aucune entrée) et le diagnostic initial. Comparer à ENV. Capturer REC. Une simple suppression du service ne restaure pas les mots de passe. Si la console de secours est inutilisable, revenir à l’instantané par l’hyperviseur ; ne pas recopier tout /etc/security à l’aveugle.
