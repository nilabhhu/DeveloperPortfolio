#!/usr/bin/env bash
# Author: Nilabh Roy (Roll No: 2601010139)
# Description: Automated folder backup script creating timestamped .tar.gz archives and logging results.

set -euo pipefail

if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>" >&2
  exit 1
fi

SOURCE_FOLDER="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
LOG_TIME="$(date '+%Y-%m-%d %H:%M:%S')"

if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Folder '$SOURCE_FOLDER' does not exist." >&2
  mkdir -p "$BACKUP_DIR"
  echo "[$LOG_TIME] FAILED: Source folder '$SOURCE_FOLDER' not found." >> "$LOG_FILE"
  exit 1
fi

mkdir -p "$BACKUP_DIR"

ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

# Archive the folder cleanly using parent directory + basename
PARENT_DIR="$(dirname "$SOURCE_FOLDER")"
FOLDER_NAME="$(basename "$SOURCE_FOLDER")"

tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$FOLDER_NAME"

BACKUP_SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"

echo "Backup created successfully: $ARCHIVE_PATH (Size: $BACKUP_SIZE)"
echo "[$LOG_TIME] SUCCESS: Backed up '$SOURCE_FOLDER' -> '$ARCHIVE_NAME' (Size: $BACKUP_SIZE)" >> "$LOG_FILE"
