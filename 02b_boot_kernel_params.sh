#!/bin/bash
# ==========================================================
# Script 02b: Modifikasi Parameter Boot Kernel
# Dijalankan di dalam terminal chroot Cubic (sebagai root)
# ==========================================================

set -e

NEW_PARAMS="fsck.mode=skip transparent_hugepage=madvise mitigations=off"

echo "[1/2] Memodifikasi parameter boot kernel di /etc/default/grub..."
if [ -f /etc/default/grub ]; then
    cp /etc/default/grub /etc/default/grub.bak
    if grep -q '^GRUB_CMDLINE_LINUX_DEFAULT=' /etc/default/grub; then
        # Tambahkan parameter jika belum ada
        for param in $NEW_PARAMS; do
            if ! grep '^GRUB_CMDLINE_LINUX_DEFAULT=' /etc/default/grub | grep -q "$param"; then
                sed -i "s|^GRUB_CMDLINE_LINUX_DEFAULT=\"\(.*\)\"|GRUB_CMDLINE_LINUX_DEFAULT=\"\1 ${param}\"|" /etc/default/grub
            fi
        done
    else
        echo "GRUB_CMDLINE_LINUX_DEFAULT=\"quiet splash ${NEW_PARAMS}\"" >> /etc/default/grub
    fi
    echo "  - /etc/default/grub diperbarui:"
    grep '^GRUB_CMDLINE_LINUX_DEFAULT=' /etc/default/grub
else
    echo "  - File /etc/default/grub tidak ditemukan, membuat template minimal..."
    mkdir -p /etc/default
    cat <<EOF > /etc/default/grub
GRUB_DEFAULT=0
GRUB_TIMEOUT=5
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash ${NEW_PARAMS}"
EOF
fi

echo "[2/2] Catatan untuk Live ISO Boot Menu di Cubic:"
echo "  - Pada tahap 'ISO Boot Configuration' di Cubic, kamu juga bisa"
echo "    menambahkan parameter boot berikut ke baris linux /casper/vmlinuz:"
echo "    ${NEW_PARAMS}"
echo "Selesai!"
