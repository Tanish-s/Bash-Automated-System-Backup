#!/bin/bash

set -u
# Script to Automate the backup
PROJECT_DIR="/home/ubuntu/bash-projects/backup-project"
cd "$PROJECT_DIR" || exit 1


SOURCE_DIR="$PROJECT_DIR/source"
BACKUP_DIR="$PROJECT_DIR/backups"
BACKUP_FILE="backup-$(date +%F-%H-%M-%S).tar.gz"
LOG_FILE="$PROJECT_DIR/backup-logs/backup.log"
echo "=============================" >>"$LOG_FILE"
echo "Script started at $(date)" >>"$LOG_FILE"


CREATE_BACKUP(){

if tar -czvf "$BACKUP_DIR/$BACKUP_FILE" "$SOURCE_DIR"
then
	echo "Backup Created Successfully at $(date '+%F %T')"
	echo "Backup Created at $(date '+%F %T')" >>"$LOG_FILE"
else
	echo "Backup Creation Failed"
	echo "Backup Creation Failed at $(date '+%F %T')" >>"$LOG_FILE"

fi
}
CREATE_BACKUP


CLEANUP_BACKUP(){

echo "Cleanup Started at $(date '+%F %T')" >>"$LOG_FILE" 
echo "Searching for backups older than 7 days..."

find "$BACKUP_DIR" -type f -mtime +7

echo "Deleting backups older than 7 days..."

find "$BACKUP_DIR" -type f -mtime +7 -delete

echo "Cleanup Completed"
echo "Cleanup Completed at $(date '+%F %T')" >>"$LOG_FILE"


}
CLEANUP_BACKUP
