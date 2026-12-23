#!/bin/bash
# ==========================================================
# Script 06: Pemasangan Otomatisasi First Boot
# Dijalankan di dalam terminal chroot Cubic (sebagai root)
# ==========================================================

set -e

echo "[1/2] Membuat skrip first-boot di /usr/local/bin/datalinux-firstboot.sh..."
cat <<'EOF' > /usr/local/bin/datalinux-firstboot.sh
#!/bin/bash
FLAG_FILE="$HOME/.datalinux_firstboot_done"

if [ -f "$FLAG_FILE" ]; then
    exit 0
fi

# Buat log inisialisasi awal di home user
{
    echo "=== DataLinux Live First Boot ==="
    echo "Waktu     : $(date)"
    echo "Hostname  : $(hostname)"
    echo "Kernel    : $(uname -r)"
    echo "RAM Total : $(free -h | awk '/^Mem:/ {print $2}')"
    echo "Status    : Sistem siap digunakan!"
} > "$HOME/datalinux-welcome.log"

# Tandai sudah pernah dijalankan sekali
touch "$FLAG_FILE"
EOF
chmod +x /usr/local/bin/datalinux-firstboot.sh

echo "[2/2] Mendaftarkan desktop autostart di /etc/skel/.config/autostart/..."
mkdir -p /etc/skel/.config/autostart
cat <<EOF > /etc/skel/.config/autostart/datalinux-firstboot.desktop
[Desktop Entry]
Type=Application
Name=DataLinux First Boot Init
Exec=/usr/local/bin/datalinux-firstboot.sh
Hidden=false
NoDisplay=true
X-GNOME-Autostart-enabled=true
EOF

echo "Selesai! Otomatisasi first boot akan jalan satu kali saat Live OS pertama dibuka."
