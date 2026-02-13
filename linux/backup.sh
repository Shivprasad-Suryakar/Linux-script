#!/bin/bash

# Use the 'pwd' command output to ensure the path is 100% correct
SOURCE_DIR="/root/90DaysOfDevOps25/linux/devops_workspace"
BACKUP_DIR="/root/90DaysOfDevOps25/linux/backups"
TIMESTAMP=$(date +%F)
FILE_NAME="backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

# Try to create the backup
tar -czf "$BACKUP_DIR/$FILE_NAME" "$SOURCE_DIR" 2>/dev/null

# Check the exit status of the LAST command (tar)
if [ $? -eq 0 ]; then
    echo -e "\e[0;32mBackup successfully created: $BACKUP_DIR/$FILE_NAME\e[0m"
else
    echo -e "\e[0;31mError: Backup failed! Check if $SOURCE_DIR exists.\e[0m"
fi
