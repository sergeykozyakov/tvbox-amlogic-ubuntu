#!/bin/bash
set -euo pipefail

# Устанавливаем минимальное количество хранимых ревизий (2)
snap set system refresh.retain=2

# Удаляем все отключенные (старые) ревизии пакетов
LANG=C snap list --all | awk '/disabled/{print $1, $3}' | while read -r snapname revision; do
    snap remove "$snapname" --revision="$revision"
done

# Удаляем из кэша старые пакеты
find /var/lib/snapd/cache/ -type f -links 1 -delete 2>/dev/null || true
