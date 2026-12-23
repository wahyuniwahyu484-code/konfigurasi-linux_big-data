#!/bin/bash
# ==========================================================
# Script 07: Verifikasi & Pengujian Sistem Otomatis
# Jalankan setelah Live OS booted (di VM / USB) atau di chroot
# ==========================================================

echo "============================================"
echo "  PENGUJIAN SISTEM - DATALINUX LIVE v1.0"
echo "============================================"

echo "[1] Identitas OS:"
grep -E 'PRETTY_NAME|VERSION_ID|LOGO' /etc/os-release 2>/dev/null || echo "  - /etc/os-release tidak ditemukan"
echo "  Hostname: $(hostname)"

echo ""
echo "[2] Kernel & Parameter Boot:"
echo "  Kernel: $(uname -r)"
sysctl fs.file-max vm.swappiness kernel.shmmax kernel.shmall net.core.somaxconn 2>/dev/null || true

echo ""
echo "[3] Repository Mirror Indonesia:"
grep -rn "id.archive.ubuntu.com" /etc/apt/sources.list /etc/apt/sources.list.d/ 2>/dev/null | head -n 5 || echo "  - Belum terdeteksi"

echo ""
echo "[4] Cek Paket Inti Data Science (Target min. 10):"
PKGS=(java gcc curl wget git unzip htop netstat python3 pip3 sqlite3 jq tmux)
FOUND=0
for cmd in "${PKGS[@]}"; do
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "  [OK] $cmd"
        FOUND=$((FOUND + 1))
    else
        echo "  [MISSING] $cmd"
    fi
done
echo "  Total terdeteksi: ${FOUND}/${#PKGS[@]}"

echo ""
echo "[5] Cek File Branding, Wallpaper, Logo & First Boot:"
for f in /usr/share/backgrounds/datalinux-wallpaper.png /usr/share/pixmaps/datalinux-logo.png /usr/local/bin/datalinux-firstboot.sh; do
    if [ -f "$f" ]; then
        echo "  [OK] $f"
    else
        echo "  [MISSING] $f"
    fi
done

echo ""
echo "[6] Cek Layanan systemd:"
systemctl is-enabled postgresql.service jupyterlab.service 2>/dev/null || true

echo "============================================"
echo "  SELESAI - Simpan output ini untuk laporan!"
echo "============================================"
