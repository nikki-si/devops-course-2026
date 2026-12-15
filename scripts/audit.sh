#!/usr/bin/env bash
set -uo pipefail
export LC_ALL=C

pass=0
fail=0

check() {
    local description=$1 expected=$2 actual=$3
    if [[ "$actual" == "$expected" ]]; then
        printf '[OK] %s\n' "$description"
        ((pass += 1))
    else
        printf '[FAIL] %s (ожидалось: %s, получено: %s)\n' "$description" "$expected" "$actual"
        ((fail += 1))
    fi
}

ssh_value() {
    awk -v key="$1" '$1 == key {print $2}' <<< "$ssh_config"
}

printf 'Аудит конфигурации %s, %s\n' "$(hostname -f)" "$(date '+%Y-%m-%d %H:%M')"
printf '[1] Служба SSH\n'
ssh_config=$(sudo -n sshd -T)
port=$(ssh_value port)
check 'Вход root запрещён' no "$(ssh_value permitrootlogin)"
check 'Парольная аутентификация отключена' no "$(ssh_value passwordauthentication)"
check 'SSH использует порт 2222' 2222 "$port"
check 'Число попыток входа' 3 "$(ssh_value maxauthtries)"

printf '[2] Межсетевой экран\n'
firewall=$(sudo -n ufw status verbose)
check 'UFW активен' active "$(awk '/^Status:/ {print $2}' <<< "$firewall")"
check 'Входящий трафик запрещён по умолчанию' deny "$(awk '/^Default:/ {print $2}' <<< "$firewall")"

printf '[3] Учётные записи\n'
awk -F: '$3 >= 1000 && $3 < 65534 {printf "  %s (uid=%s)\n", $1, $3}' /etc/passwd

printf '[4] Веб-сервер\n'
check 'Nginx запущен' active "$(systemctl is-active nginx)"
nginx_ok=no
if sudo -n nginx -t >/dev/null 2>&1; then nginx_ok=yes; fi
check 'Конфигурация Nginx корректна' yes "$nginx_ok"
cert_ok=no
if openssl x509 -in /etc/ssl/certs/devops.crt -noout -checkend "${AUDIT_TLS_MIN_SECONDS:-2592000}" >/dev/null 2>&1; then cert_ok=yes; fi
check 'Сертификат действует не менее заданного срока' yes "$cert_ok"
check 'Нет файлов с разрешением на запись всем' '' "$(find /var/www/devops-site -perm -o+w -print)"
check 'Права закрытого ключа' 600 "$(sudo -n stat -c '%a' /etc/ssl/private/devops.key)"

printf '[5] Контейнеризация\n'
check 'Docker Engine запущен' active "$(systemctl is-active docker)"
check 'База данных готова' healthy "$(docker inspect -f '{{.State.Health.Status}}' app-db-1 2>/dev/null)"
ports=$(ss -H -tln | awk '$4 ~ /:(5000|5432)$/ && $4 !~ /^(127\.0\.0\.1|\[::1\]):/ {print $4}')
check 'Порты приложения и СУБД недоступны на внешних адресах' '' "$ports"
check 'Привязка приложения к loopback' 127.0.0.1:5000 "$(docker port app-app-1 5000/tcp 2>/dev/null)"
check 'Права окружения приложения' 600 "$(stat -c '%a' "$HOME/app/.env" 2>/dev/null)"

printf 'Пройдено: %d, не пройдено: %d\n' "$pass" "$fail"
(( fail == 0 ))
