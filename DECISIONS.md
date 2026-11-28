# Décisions
1. Ubuntu 24.04 LTS sur VM jetable et comptes locaux. Le sujet du professeur est la sécurité PAM ; les seuils et l’architecture sont des choix pédagogiques.
2. Un client pamtester et un service pamlab sans inclusion des common-*. Le même client peut demander des opérations distinctes sans créer de session.
3. Mot de passe de 14 caractères minimum et trois classes ; seuil d’exercice de trois échecs en 300 s, restriction 120 s. Ces valeurs rendent les transitions observables en séance.
4. Répertoire de compteurs privé au service sous /run. Les comptes du TP et leurs secrets demeurent des comptes Linux réels du clone.
5. Le 28 novembre, l’équipe a choisi myj-youssef/depot-projet-securite-pam pour la livraison sur branche de revue.
6. Le calendrier explicite de quatre jours remplace les sept jours proposés dans le guide joint. Les preuves sont produites par les étudiants.
