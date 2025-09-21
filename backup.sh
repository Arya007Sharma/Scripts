#!/bin/bash


SOURCE_DIR="/home/arya/mydata"


DEST_DIR="/home/arya/backups"


BACKUP_FILE="$DEST_DIR/backup_$(date +%F_%H-%M-%S).tar.gz"


mkdir -p "$DEST_DIR"


if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    echo " Backup created: $BACKUP_FILE"
else
    echo " Backup failed"
fi

