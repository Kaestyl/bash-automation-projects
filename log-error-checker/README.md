# Log Error Checker

A bash script that scans recently modified log files for ERROR, FATAL, 
and CRITICAL entries, and generates a readable report.

## What it does

- Finds `.log` files modified in the last 24 hours
- Searches each file for ERROR, FATAL, and CRITICAL patterns
- Counts occurrences of each pattern per file
- Writes all findings into a single report file

## Why this matters

Manually scanning logs for issues doesn't scale. This script demonstrates 
automated log analysis — a common first step in monitoring and 
troubleshooting workflows, turning raw log noise into a structured, 
readable summary.

## Tech used

- Bash scripting
- Linux `find`, `grep`
- Bash arrays and nested loops

## How it works

1. Finds log files modified in the last 24 hours using `find` with `-mtime`
2. Loops through each file, then loops through each error pattern 
   (ERROR, FATAL, CRITICAL) using a nested loop
3. Uses `grep` to list matching lines, and `grep -c` to count them
4. Appends all results to a single report file using `>>`

## How to run it

\`\`\`bash
chmod +x log_error_checker.sh
./log_error_checker.sh
\`\`\`

**Prerequisites:**
- Log files present in the directory specified by `LOG_DIR` 
  (update this variable in the script to match your setup)

## Sample output

(paste a snippet of your report.txt content here once you've run it)
