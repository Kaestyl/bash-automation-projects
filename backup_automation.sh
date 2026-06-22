#!/bin/bash

SOURCE_DIR=/home/user/logs
BACKUP_DIR=/home/user/backups
DATE=$(date +%Y-%m-%d)
BACKUP_DEST="$BACKUP_DIR/$DATE"
S3_BUCKET="s3://emmanuel-backup-logs-2026"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DEST"

find "$SOURCE_DIR" -name "*.log" -mtime -1 -exec cp {} "$BACKUP_DEST" \;

aws s3 cp "$BACKUP_DEST" "$S3_BUCKET/$DATE" --recursive

find "$BACKUP_DIR" -maxdepth 1 -type d -mtime +7 -exec rm -rf {} \;

echo "Backup completed: $(date) - Files backed up to $BACKUP_DEST and $S3_BUCKET/$DATE" >> "$LOG_FILE"
