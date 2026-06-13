#!/bin/bash
# Script Backup Otomatis - Titis Widiyawati (3325600087)

BACKUP_SOURCE="/mnt/dataku_titis"
BACKUP_DEST="/backup"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup_titis_${TIMESTAMP}.tar.gz"

echo "========================================="
echo "BACKUP - $(date)"
echo "========================================="

# Buat direktori backup
sudo mkdir -p $BACKUP_DEST

# Cek sumber backup
if [ ! -d "$BACKUP_SOURCE" ]; then
    echo "ERROR: Folder $BACKUP_SOURCE tidak ada!"
    exit 1
fi

# Lakukan backup
echo "Backup ke: ${BACKUP_DEST}/${BACKUP_NAME}"
sudo tar -czf "${BACKUP_DEST}/${BACKUP_NAME}" $BACKUP_SOURCE 2>/dev/null

if [ $? -eq 0 ]; then
    SIZE=$(sudo ls -lh "${BACKUP_DEST}/${BACKUP_NAME}" | awk '{print $5}')
    echo "✅ BACKUP BERHASIL - $(date)"
    echo "   File: $BACKUP_NAME | Ukuran: $SIZE"
else
    echo "❌ BACKUP GAGAL - $(date)"
fi

echo ""
echo "Daftar backup di /backup/:"
ls -lh $BACKUP_DEST/
