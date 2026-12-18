#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
remote=${DEPLOY_REMOTE:-devops}
remote_dir=${DEPLOY_REMOTE_DIR:-/var/www/devops-site}
site_url=${DEPLOY_SITE_URL:-https://devops.local/}
ca_cert=${DEPLOY_CA_CERT:-"$HOME/devops.crt"}
dry_run=false
rsync_options=(-avz --delete --chmod=Du=rwx,Dgo=rx,Fu=rw,Fgo=r)

case "$#:${1-}" in
    0:) ;;
    1:--dry-run) dry_run=true; rsync_options+=(--dry-run --itemize-changes) ;;
    *) printf 'Использование: %s [--dry-run]\n' "$0" >&2; exit 1 ;;
esac
if [[ ! -f "$root/site/index.html" ]]; then
    printf 'Отсутствует site/index.html\n' >&2
    exit 1
fi
if [[ -n "$(git -C "$root" status --porcelain)" ]]; then
    printf 'Зафиксируйте изменения в Git перед деплоем\n' >&2
    exit 1
fi

export RSYNC_RSH="${RSYNC_RSH:-ssh} -o BatchMode=yes -o ConnectTimeout=8"
rsync "${rsync_options[@]}" -- "$root/site/" "$remote:$remote_dir/" || exit 1
if [[ "$dry_run" == true ]]; then
    exit 0
fi

curl_options=(--fail --silent --show-error --max-time 10 --cacert "$ca_cert")
if [[ -n "${DEPLOY_RESOLVE:-}" ]]; then
    curl_options+=(--resolve "$DEPLOY_RESOLVE")
fi
if ! curl "${curl_options[@]}" "$site_url" >/dev/null; then
    printf 'Проверка HTTPS завершилась ошибкой\n' >&2
    exit 1
fi
printf 'Доставлен коммит %s\n' "$(git -C "$root" rev-parse --short HEAD)"
