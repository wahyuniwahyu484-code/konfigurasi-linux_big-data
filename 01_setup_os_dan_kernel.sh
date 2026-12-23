#!/bin/bash
# ==========================================================
# Script 01: Repository Indonesia, Debloat, Paket Tema & Kernel Runtime
# Dijalankan di dalam terminal chroot Cubic (sebagai root)
# ==========================================================

set -e

echo "[1/5] Mengatur repository mirror Indonesia (Ubuntu 24.04 Noble)..."
if [ -f /etc/apt/sources.list.d/ubuntu.sources ]; then
    cp /etc/apt/sources.list.d/ubuntu.sources /etc/apt/sources.list.d/ubuntu.sources.bak
    sed -i 's|http://archive.ubuntu.com/ubuntu|http://id.archive.ubuntu.com/ubuntu|g' /etc/apt/sources.list.d/ubuntu.sources
    sed -i 's|http://security.ubuntu.com/ubuntu|http://id.archive.ubuntu.com/ubuntu|g' /etc/apt/sources.list.d/ubuntu.sources
elif [ -f /etc/apt/sources.list ]; then
    cp /etc/apt/sources.list /etc/apt/sources.list.bak
    sed -i 's|http://archive.ubuntu.com/ubuntu|http://id.archive.ubuntu.com/ubuntu|g' /etc/apt/sources.list
fi
apt update -y

echo "[2/5] Menghapus minimal 5 paket bawaan yang tidak relevan..."
REMOVE_PKGS=(
    "thunderbird"
    "transmission-gtk"
    "parole"
    "xfburn"
    "sgt-puzzles"
    "hexchat"
    "pidgin"
)
for pkg in "${REMOVE_PKGS[@]}"; do
    if dpkg -l | grep -q "^ii  ${pkg} "; then
        DEBIAN_FRONTEND=noninteractive apt purge -y "${pkg}" || true
        echo "  - Removed: ${pkg}"
    fi
done

echo "[3/5] Menginstal minimal 10 paket inti & utilitas sesuai tema Data Science..."
DEBIAN_FRONTEND=noninteractive apt install -y \
    openjdk-17-jdk \
    build-essential \
    curl \
    wget \
    git \
    unzip \
    htop \
    net-tools \
    software-properties-common \
    python3-pip \
    python3-venv \
    sqlite3 \
    jq \
    tmux

echo "[4/5] Menerapkan konfigurasi kernel runtime untuk Big Data & PostgreSQL..."
if [ -f "./02_sysctl_bigdata.conf" ]; then
    cp ./02_sysctl_bigdata.conf /etc/sysctl.d/99-bigdata.conf
else
    cat <<EOF > /etc/sysctl.d/99-bigdata.conf
fs.file-max = 2097152
vm.swappiness = 10
kernel.shmmax = 2147483648
kernel.shmall = 2097152
net.core.somaxconn = 1024
EOF
fi
sysctl --system || true

echo "[5/5] Menambahkan shortcut desktop ke /etc/skel/Desktop..."
mkdir -p /etc/skel/Desktop
if [ -d "./desktop_shortcuts" ]; then
    cp ./desktop_shortcuts/*.desktop /etc/skel/Desktop/
    chmod +x /etc/skel/Desktop/*.desktop
fi

echo "Selesai! Repo Indonesia, debloat, 14 paket inti, dan sysctl runtime siap."
