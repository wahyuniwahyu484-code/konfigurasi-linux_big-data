#!/bin/bash
# ==========================================================
# Script 05: Kustomisasi Wallpaper & Tema Desktop (XFCE)
# Dijalankan di dalam terminal chroot Cubic (sebagai root)
# ==========================================================

set -e

WALLPAPER_SRC="./assets/datalinux-wallpaper.png"
WALLPAPER_DEST="/usr/share/backgrounds/datalinux-wallpaper.png"

echo "[1/3] Menyalin wallpaper default ke /usr/share/backgrounds/..."
mkdir -p /usr/share/backgrounds
if [ -f "${WALLPAPER_SRC}" ]; then
    cp "${WALLPAPER_SRC}" "${WALLPAPER_DEST}"
    chmod 644 "${WALLPAPER_DEST}"
fi

echo "[2/3] Mengatur konfigurasi wallpaper & tema gelap XFCE di /etc/skel..."
XFCE_CONF_DIR="/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml"
mkdir -p "${XFCE_CONF_DIR}"

cat <<EOF > "${XFCE_CONF_DIR}/xfce4-desktop.xml"
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty">
    <property name="screen0" type="empty">
      <property name="monitor0" type="empty">
        <property name="workspace0" type="empty">
          <property name="last-image" type="string" value="${WALLPAPER_DEST}"/>
          <property name="image-style" type="int" value="5"/>
        </property>
      </property>
    </property>
  </property>
</channel>
EOF

cat <<EOF > "${XFCE_CONF_DIR}/xsettings.xml"
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
  <property name="Net" type="empty">
    <property name="ThemeName" type="string" value="Greybird-dark"/>
    <property name="IconThemeName" type="string" value="elementary-xfce-dark"/>
  </property>
</channel>
EOF

echo "[3/3] Menyalin fallback wallpaper XFCE jika direktori sistem tersedia..."
if [ -d "/etc/xdg/xfce4/xfconf/xfce-perchannel-xml" ]; then
    cp "${XFCE_CONF_DIR}/xfce4-desktop.xml" /etc/xdg/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml 2>/dev/null || true
fi

echo "Selesai! Wallpaper dan tema default DataLinux Live telah dikonfigurasi."
