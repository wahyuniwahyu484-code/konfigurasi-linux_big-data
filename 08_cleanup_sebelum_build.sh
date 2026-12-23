#!/bin/bash
# ==========================================================
# Script 08: Cleanup Sebelum Build ISO di Cubic
# Jalankan paling akhir setelah Orang 2 selesai integrasi
# ==========================================================

set -e

echo "[1/4] Membersihkan cache apt..."
apt autoremove -y
apt clean
rm -rf /var/lib/apt/lists/*

echo "[2/4] Membersihkan file temporary..."
rm -rf /tmp/*
rm -rf /var/tmp/*

echo "[3/4] Membersihkan log sistem lama..."
find /var/log -type f -name "*.log" -exec truncate -s 0 {} \;
find /var/log -type f -name "*.gz" -delete

echo "[4/4] Memastikan izin /etc/skel/Desktop..."
if [ -d "/etc/skel/Desktop" ]; then
    chmod +x /etc/skel/Desktop/*.desktop 2>/dev/null || true
fi

echo "Cleanup selesai! Silakan lanjut ke proses Generate ISO di Cubic."
