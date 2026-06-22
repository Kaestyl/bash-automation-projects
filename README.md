# Backup Automation Script

A bash script that automates log file backups locally and to AWS S3, 
with automatic cleanup of old backups.

## What it does

- Finds `.log` files modified in the last 24 hours
- Copies them into a dated local backup folder
- Pushes the same backup to an S3 bucket
- Automatically deletes local backups older than 7 days
- Logs every run to a persistent backup history file

## Why this matters

Manual backups get forgotten. This script demonstrates automated, 
repeatable backup logic — a foundational pattern in real infrastructure 
and DevOps workflows, combining local file management with cloud storage.

## Tech used

- Bash scripting
- AWS CLI (S3)
- Linux `find`, `cp`, `mkdir`, `rm` commands

## How it works

1. Sets up source/destination paths and today's date as variables
2. Creates a dated backup folder if it doesn't exist
3. Finds recently modified log files and copies them locally
4. Uploads the backup folder to S3 using `aws s3 cp --recursive`
5. Removes local backup folders older than 7 days
6. Logs the result of each run

## How to run it

\`\`\`bash
chmod +x backup_automation.sh
./backup_automation.sh
\`\`\`

**Prerequisites:**
- AWS CLI installed and configured (`aws configure`)
- An existing S3 bucket (update `S3_BUCKET` variable in the script)

## Sample output

(paste a snippet of your backup.log content here once you've run it)
