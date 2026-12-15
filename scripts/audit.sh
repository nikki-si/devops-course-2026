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

printf 'Пройдено: %d, не пройдено: %d\n' "$pass" "$fail"
(( fail == 0 ))
