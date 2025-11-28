# Решение задания по резервному копированию

## Задание 1: Команда rsync
\`\`\`bash
rsync -avh --checksum --exclude='.*' --exclude='gitlab/' ~/ /tmp/backup/
\`\`\`

## Задание 2: Скрипт и cron
- Скрипт: /usr/local/bin/backup_home.sh
- Cron: 0 2 * * * /usr/local/bin/backup_home.sh
- Логи: journalctl | grep home-backup

## Проверка выполнения
- Rsync код: 0 (успех)
- Логи в syslog присутствуют
- Backup создан в /tmp/backup/
