#!/bin/bash
# Script Cek Space HDD - Titis Widiyawati (3325600087)

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'

clear
echo "========================================="
echo "LAPORAN STATUS DISK HDD"
echo "Titis Widiyawati - 3325600087"
echo "========================================="
echo ""
echo "Waktu: $(date)"
echo ""

# Tampilkan informasi disk
echo "--- INFORMASI DISK ---"
df -h
echo ""

# Hitung persentase penggunaan
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
REMAINING=$((100 - USAGE))

echo "--- NOTIFIKASI SPACE ---"
if [ $USAGE -ge 90 ]; then
    echo "⚠️ PERINGATAN KRITIS! Space HDD anda tinggal ${REMAINING}%"
elif [ $USAGE -ge 75 ]; then
    echo "⚠️ PERINGATAN! Space HDD anda tinggal ${REMAINING}%"
else
    echo "✅ Space HDD anda tinggal ${REMAINING}%"
fi

echo ""
echo "TERPAKAI: ${USAGE}% | TERSISA: ${REMAINING}%"
echo "========================================="

# Simpan ke log
LOG_FILE="$HOME/tugas_manajemen_data/disk_report.log"
echo "[$(date)] Space HDD tersisa: ${REMAINING}% (Terpakai: ${USAGE}%)" >> $LOG_FILE
echo "Log tersimpan di: $LOG_FILE"
