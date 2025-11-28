#!/bin/bash

USER_HOME="$HOME"
BACKUP_DIR="/tmp/backup"
LOG_TAG="home-backup"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
LOG_FILE="/tmp/backup.log"

mkdir -p "$BACKUP_DIR"
logger -t "$LOG_TAG" "Начало резервного копирования домашней директории $USER_HOME"

echo "=== Резервное копирование начато: $TIMESTAMP ===" > "$LOG_FILE"
rsync -avh --delete --checksum --exclude='.*' --exclude='gitlab/' "$USER_HOME/" "$BACKUP_DIR/" >> "$LOG_FILE" 2>&1
RSYNC_EXIT_CODE=$?

echo "=== Код завершения rsync: $RSYNC_EXIT_CODE ===" >> "$LOG_FILE"

SUCCESS_CODES="0 23 24"
if [[ " $SUCCESS_CODES " =~ " $RSYNC_EXIT_CODE " ]]; then
    logger -t "$LOG_TAG" "Резервное копирование успешно завершено в $TIMESTAMP (код: $RSYNC_EXIT_CODE)"
    exit 0
else
    logger -t "$LOG_TAG" "ОШИБКА: Резервное копирование не удалось в $TIMESTAMP (код: $RSYNC_EXIT_CODE)"
    exit 1
fi
