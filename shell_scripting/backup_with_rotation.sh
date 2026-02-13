#!/bin/bash
# Cron Example: 0 2 * * * /root/90DaysOfDevOps25/shell_scripting/backup_with_rotation.sh /root/90DaysOfDevOps25/shell_scripting/devops_test

# --- Check if a directory path was provided ---
if [ -z "$1" ]; then
    echo -e "\e[0;31mError: Please provide the directory path to back up.\e[0m"
    echo "Usage: $0 /path/to/directory"
    exit 1
fi

# Use realpath to resolve paths correctly even if they use relative names
TARGET_DIR=$(realpath "$1")

# --- Check if the provided path is a valid directory ---
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "\e[0;31mError: '$TARGET_DIR' is not a valid directory.\e[0m"
    exit 1
fi

# Define the backup location and timestamp
BACKUP_ROOT="${TARGET_DIR}/backups"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
CURRENT_BACKUP_PATH="${BACKUP_ROOT}/backup_${TIMESTAMP}"

# Create the backup root folder if it doesn't exist
mkdir -p "$BACKUP_ROOT"

# --- Perform the Backup ---
echo "Starting backup of $TARGET_DIR..."

# rsync is the standard for backups.
# -a: archive mode (preserves permissions, symlinks, etc.)
# --exclude: natively supported to ignore the backup folder
rsync -a --exclude="backups" "$TARGET_DIR/" "$CURRENT_BACKUP_PATH/"

if [ $? -eq 0 ]; then
    echo -e "\e[0;32mBackup created successfully at: $CURRENT_BACKUP_PATH\e[0m"
else
    echo -e "\e[0;31mError: Backup failed.\e[0m"
    exit 1
fi

# --- Implement Rotation (Keep only the last 3) ---
echo "Performing rotation..."

# List folders by time (oldest first), exclude the last 3 most recent
BACKUPS_TO_DELETE=$(ls -1tr "$BACKUP_ROOT" 2>/dev/null | head -n -3)

if [ -n "$BACKUPS_TO_DELETE" ]; then
    for folder in $BACKUPS_TO_DELETE; do
        echo "Removing old backup: $folder"
        rm -rf "${BACKUP_ROOT}/${folder}"
    done
    echo -e "\e[0;33mRotation complete. Only the 3 most recent backups remain.\e[0m"
else
    echo "No old backups to rotate."
fi
