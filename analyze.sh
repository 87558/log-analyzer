#!/bin/bash

LOG_FILE="$1"

if [ -z "$LOG_FILE" ]; then
    echo "Использование: $0 <файл_лога>"
    exit 1
fi

if [ ! -f "$LOG_FILE" ]; then
    echo "Ошибка: файл '$LOG_FILE' не найден"
    exit 1
fi

echo "=== Записи по уровням ==="
awk '{print $3}' "$LOG_FILE" | sort | uniq -c | sort -rn 
echo ""
echo "=== Топ повторяющихся ошибок ==="
grep " ERROR " "$LOG_FILE" | sed 's/.* ERROR *//' | sort | uniq -c | sort -rn | head -5
