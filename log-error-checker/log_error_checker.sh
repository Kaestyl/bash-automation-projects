#!/bin/bash

LOG_DIR=/home/user/logs
LOG_FILES=$(find "$LOG_DIR" -name "*.log" -mtime -1)
ERROR_PATTERNS=("ERROR" "FATAL" "CRITICAL")
REPORT=/home/user/logs/report.txt

> "$REPORT"   # start with a clean report each run

for LOG_FILE in $LOG_FILES; do
    for PATTERN in "${ERROR_PATTERNS[@]}"; do
        echo -e "\nList of $PATTERN in $LOG_FILE" >> "$REPORT"
        grep "$PATTERN" "$LOG_FILE" >> "$REPORT"

        echo -e "\nNumber of $PATTERN occurrences in $LOG_FILE" >> "$REPORT"
        grep -c "$PATTERN" "$LOG_FILE" >> "$REPORT"
    done
done

echo "Report generated at $REPORT"
