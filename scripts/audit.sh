#!/usr/bin/env bash
# Résumé agrégé ; ne reproduit aucune ligne de journal.
set -eu -o pipefail
summarize() {
    awk '/pam_[[:alnum:]_]+\(pamlab:(auth|account|password)\)/ {
        if ($0 ~ /\(pamlab:auth\)/) auth++
        if ($0 ~ /\(pamlab:account\)/) account++
        if ($0 ~ /\(pamlab:password\)/) password++
    }
    END {printf "Lignes du service : auth=%d account=%d password=%d\n",auth,account,password}'
}
case "${1:-journal}" in
    journal) journalctl --no-pager --since "${2:-15 minutes ago}" -o cat | summarize ;;
    fichier) summarize < "${2:-/var/log/auth.log}" ;;
    *) echo 'Usage : audit.sh journal [début] | fichier [chemin]' >&2; exit 2 ;;
esac
