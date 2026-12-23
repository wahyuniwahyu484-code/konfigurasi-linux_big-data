#!/bin/bash
# ==========================================================
# Script 04: Pengelolaan Layanan systemd untuk Live OS
# Dijalankan di dalam terminal chroot Cubic (sebagai root)
# ==========================================================

set -e

echo "[1/3] Menonaktifkan layanan yang tidak esensial saat boot Live OS..."
OPTIONAL_DISABLE=(
    "bluetooth.service"
    "cups.service"
    "cups-browsed.service"
    "ModemManager.service"
    "avahi-daemon.service"
)
for svc in "${OPTIONAL_DISABLE[@]}"; do
    if systemctl list-unit-files | grep -q "^${svc}"; then
        systemctl disable "${svc}" || true
        echo "  - Disabled: ${svc}"
    fi
done

echo "[2/3] Mengatur PostgreSQL ke mode manual agar hemat RAM saat boot..."
if systemctl list-unit-files | grep -q "^postgresql.service"; then
    systemctl disable postgresql.service || true
    echo "  - PostgreSQL diset manual (jalankan: sudo systemctl start postgresql)"
fi

echo "[3/3] Membuat template unit systemd jupyterlab.service (opsional)..."
cat <<EOF > /etc/systemd/system/jupyterlab.service
[Unit]
Description=JupyterLab Data Science Server
After=network.target

[Service]
Type=simple
WorkingDirectory=/home/ubuntu
ExecStart=/usr/bin/env bash -c "command -v jupyter >/dev/null && jupyter lab --no-browser --ip=127.0.0.1 --port=8888 || python3 -m jupyterlab --no-browser --ip=127.0.0.1 --port=8888"
Restart=on-failure

[Install]
WantedBy=multi-user.target
EOF
systemctl disable jupyterlab.service 2>/dev/null || true

echo "Selesai! Konfigurasi systemd diterapkan."
