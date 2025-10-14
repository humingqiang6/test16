#!/bin/bash

# Check if source directory is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <source_directory> [destination_directory]"
  echo "  destination_directory defaults to ./backups if not provided"
  exit 1
fi

SOURCE_DIR="$1"

# Set destination directory, default to ./backups
DEST_DIR="${2:-./backups}"

# Create destination directory if it doesn't exist
mkdir -p "$DEST_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create backup directory name
BACKUP_NAME="$DEST_DIR/backup_$TIMESTAMP"

# Perform the backup using rsync
echo "Starting backup from $SOURCE_DIR to $BACKUP_NAME..."
rsync -av --exclude='*.tmp' "$SOURCE_DIR/" "$BACKUP_NAME/"

# Check if rsync was successful
if [ $? -eq 0 ]; then
  echo "Backup completed successfully: $BACKUP_NAME"
else
  echo "Backup failed!"
  exit 1
fi