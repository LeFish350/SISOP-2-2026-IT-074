#!/bin/bash

# Format Waktu: DDMMYYYY-HHMMSS
TIMESTAMP=$(date +"%d%m%Y-%H%M%S")
BACKUP_NAME="farewell_backup_${TIMESTAMP}.zip"

cd osboot

# Periksa apakah file-file ada sebelum di zip
if [ -f bzImage ] && [ -f single.gz ] && [ -f multi.gz ] && [ -f farewell.iso ]; then
    zip "$BACKUP_NAME" bzImage single.gz multi.gz farewell.iso
    
    # Hapus file mentah setelah di-backup
    rm -f bzImage single.gz multi.gz farewell.iso
    
    echo "Backup completed: osboot/$BACKUP_NAME"
else
    echo "Error: Some output files are missing. Cannot create backup."
fi

cd ..
