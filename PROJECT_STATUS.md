# État de reprise · 28 novembre 2026
**Phase en attente : 4 — expériences humaines sur clones Ubuntu.**
| Phase | État |
|---|---|
| 1 · Recherche et architecture | Sources Noble, guide amont et client Debian consignés ; politiques et schémas préparés. |
| 2 · Implémentation | Livraison sur feature/pam-lab pour revue avant fusion. |
| 3 · Revue et guides | Syntaxe Bash, cas synthétique et revue statique de la pile réalisés. Guides individuels et matrice disponibles. Revue humaine à effectuer. |
| 4 · Expériences | 0/13 exécutées ; aucune preuve fournie. |
| 5 · Intégration | INT et REC attendent une VM et les essais des étudiants. |
| 6 · Livrables | Rapport français éditable, PDF, diaporama et soutenance préparés. Révision finale après preuves. |
**GitHub.** Dépôt choisi par l’équipe : https://github.com/myj-youssef/depot-projet-securite-pam. Branche de revue : feature/pam-lab.
**Décisions et limites.** Voir DECISIONS.md. Aucune commande PAM privilégiée exécutée lors de la préparation. Le profil d’un paquet peut affecter les common-* ; documenter la différence d’installation. La persistance de /run et les sources de journal doivent être vérifiées sur chaque clone.
**Reprise immédiate.** Zidane réalise ENV puis CFG selon son guide ; Youssef, Mohammed et Marouane exécutent leurs cas sur clones. Transmettre pour revue les fiches expurgées avec versions et commit. Intégrer uniquement les observations justifiées dans tests/matrice.csv, academic/rapport.docx et academic/presentation.pptx ; réexporter le PDF. Réaliser INT et REC, puis la checklist de soutenance.
