# log-analyzer

Bash-скрипт для быстрого анализа лог-файлов: считает записи по уровням (INFO/WARN/ERROR) и показывает топ повторяющихся ошибок.

## Использование

    ./analyze.sh <файл_лога>

## Пример

    ./analyze.sh sample/app.log

    === Записи по уровням ===
          4 ERROR
          3 INFO
          2 WARN

    === Топ повторяющихся ошибок ===
          3 Connection refused: db:5432
          1 Timeout waiting for response from auth

## Формат лога

    ДАТА ВРЕМЯ УРОВЕНЬ СООБЩЕНИЕ

## Как работает

Используются стандартные утилиты Linux: `awk`, `grep`, `sed`, `sort`, `uniq`.
