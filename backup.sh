#!/bin/bash

BACKUP_DIR="$HOME/Backups"

create_backup_dir() {
    if [ ! -d "$BACKUP_DIR" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "Backup directory created: $BACKUP_DIR"
    fi
}

# ---------- Function: take_backup ----------
# $1 = backup garnu parne file/folder ko path
take_backup() {
    SOURCE="$1"

    # Source exist garxa ki nai check garne
    if [ ! -e "$SOURCE" ]; then
        echo "Error: '$SOURCE' xaina. Path check garnus."
        return 1
    fi

    # Source ko naam matra nikalne (path haटाउने)
    BASE_NAME=$(basename "$SOURCE")

    # Date ra time ko timestamp banaune -> e.g. 2026-08-06_14-30-05
    TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

    # Final backup file name
    BACKUP_NAME="${BASE_NAME}_${TIMESTAMP}.tar.gz"

    echo "Backing up '$SOURCE' ..."

    # tar command le folder ra file duvai ko compressed backup banauxa
    tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE" 2>/tmp/backup_err.log

    if [ $? -eq 0 ]; then
        echo "Backup successful!"
        echo "Saved as : $BACKUP_DIR/$BACKUP_NAME"
    else
        echo "Backup failed. Error details:"
        cat /tmp/backup_err.log
        return 1
    fi
}

# ---------- Function: list_backups ----------
# Aile samma bhayeka backup haru dekhaune
list_backups() {
    echo "----------------------------------------"
    echo " Existing Backups in $BACKUP_DIR"
    echo "----------------------------------------"
    if [ -d "$BACKUP_DIR" ] && [ "$(ls -A "$BACKUP_DIR" 2>/dev/null)" ]; then
        ls -lh "$BACKUP_DIR"
    else
        echo "NO backup."
    fi
}

# ---------- Main Program ----------
create_backup_dir

echo "=========================================="
echo "        FILE BACKUP SYSTEM"
echo "=========================================="
echo "1. Take a new backup"
echo "2. View existing backups"
echo "3. Exit"
echo "=========================================="
read -p "Choose an option [1-3]: " CHOICE

case $CHOICE in
    1)
        read -p "Enter full path of file/folder to backup: " TARGET
        take_backup "$TARGET"
        ;;
    2)
        list_backups
        ;;
    3)
        echo "Exiting Backup System. Thankyou!"
        exit 0
        ;;
    *)
        echo "Invalid option.  choose 1,2 or 3."
        ;;
esac