#!/bin/bash
# Script membuat user otomatis - Titis Widiyawati (3325600087)

USER_FILE="daftar_user.txt"

echo "========================================="
echo "PROSES PEMBUATAN USER OTOMATIS"
echo "Titis Widiyawati - 3325600087"
echo "========================================="

if [ ! -f "$USER_FILE" ]; then
    echo "ERROR: File $USER_FILE tidak ditemukan!"
    exit 1
fi

while IFS= read -r username; do
    if [ -n "$username" ]; then
        password="${username}@123"
        
        if id "$username" &>/dev/null 2>&1; then
            echo "⚠️ User $username sudah ada"
        else
            sudo useradd -m -s /bin/bash "$username"
            echo "$username:$password" | sudo chpasswd
            echo "✅ User $username BERHASIL dibuat (Password: $password)"
        fi
    fi
done < "$USER_FILE"

echo ""
echo "========================================="
echo "VERIFIKASI USER:"
echo "========================================="
for user in titiswidiyawati aisah_nur_hatami naura_nur_arofah meidinha afzaal_wiryamanta; do
    if id "$user" &>/dev/null 2>&1; then
        echo "✓ $user"
    fi
done
