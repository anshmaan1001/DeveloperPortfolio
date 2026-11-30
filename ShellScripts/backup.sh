#!/bin/bash
# Usage: bash backup.sh <source-folder>
if [ -z "$1" ]; then echo "Usage: bash backup.sh <source-folder>"; exit 1; fi
SOURCE="$1"
if [ ! -d "$SOURCE" ]; then echo "Error: folder '$SOURCE' does not exist."; exit 1; fi
mkdir -p backups
STAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE="backups/backup_$STAMP.tar.gz"
tar -czf "$ARCHIVE" "$SOURCE"
echo "Backup created: $ARCHIVE"
