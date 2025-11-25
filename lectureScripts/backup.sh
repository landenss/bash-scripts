#!/bin/bash

SOURCE_FILE=$1
BACKUP_DIR=backup

mkdir -p $BACKUP_DIR

cp "$SOURCE_FILE" "$BACKUP/$(basename $SOURCE_FILE).$(date +%Y%m%d_%H%M%S)"

echo "Backed up!"
