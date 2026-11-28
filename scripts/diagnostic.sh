#!/usr/bin/env bash
# Inventaire local sans privilèges, écriture ni lecture de secrets.
set -u
. /etc/os-release
errors=0
check() {
    if "$@"; then return 0; fi
    printf 'À vérifier : %s\n' "$*" >&2
    errors=1
}
printf 'Système : %s\n' "$PRETTY_NAME"
check test "$ID" = ubuntu
check test "${VERSION_ID:-}" = 24.04
for tool in pamtester faillock; do check command -v "$tool"; done
for module in unix succeed_if faillock access pwquality deny; do
    path=$(find /usr/lib -path "*/security/pam_${module}.so" -print -quit)
    if [[ -n "$path" ]]; then printf '%s\n' "$path"; else
        printf 'Absent : pam_%s.so\n' "$module"; errors=1
    fi
done
dpkg-query -W -f='${Package} ${Version} ${Status}\n' libpam-modules libpam-modules-bin libpam-pwquality pamtester || errors=1
printf 'Virtualisation déclarée : '
systemd-detect-virt --vm || true
exit "$errors"
