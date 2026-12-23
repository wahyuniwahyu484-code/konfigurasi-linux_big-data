#!/bin/bash
# ==========================================================
# Script 03: Branding, Identitas & Logo Live OS
# Dijalankan di dalam terminal chroot Cubic (sebagai root)
# ==========================================================

set -e

DISTRO_NAME="DataLinux Live"
DISTRO_ID="datalinux"
DISTRO_VERSION="1.0 LTS"
HOSTNAME_NEW="datalinux-live"

echo "[1/4] Mengubah /etc/os-release..."
cat <<EOF > /etc/os-release
PRETTY_NAME="${DISTRO_NAME} ${DISTRO_VERSION}"
NAME="${DISTRO_NAME}"
VERSION_ID="24.04"
VERSION="${DISTRO_VERSION} (Data Science & Big Data Edition)"
ID=${DISTRO_ID}
ID_LIKE=ubuntu
LOGO=datalinux-logo
HOME_URL="https://ubuntu.com/"
EOF

echo "[2/4] Mengubah /etc/lsb-release..."
cat <<EOF > /etc/lsb-release
DISTRIB_ID=${DISTRO_NAME}
DISTRIB_RELEASE=24.04
DISTRIB_CODENAME=datalinux
DISTRIB_DESCRIPTION="${DISTRO_NAME} ${DISTRO_VERSION}"
EOF

echo "[3/4] Mengubah hostname..."
echo "${HOSTNAME_NEW}" > /etc/hostname

echo "[4/4] Memasang logo distro ke /usr/share/pixmaps/..."
mkdir -p /usr/share/pixmaps
if [ -f "./assets/datalinux-logo.png" ]; then
    cp ./assets/datalinux-logo.png /usr/share/pixmaps/datalinux-logo.png
    chmod 644 /usr/share/pixmaps/datalinux-logo.png
    echo "  - Logo dipasang di /usr/share/pixmaps/datalinux-logo.png"
else
    echo "  - PERINGATAN: ./assets/datalinux-logo.png tidak ditemukan!"
fi

echo "Branding OS selesai! Nama distro: ${DISTRO_NAME} ${DISTRO_VERSION}"
