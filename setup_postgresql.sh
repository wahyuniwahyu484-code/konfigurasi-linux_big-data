
#!/bin/bash
# =====================================================
# SETUP DATABASE POSTGRESQL
# Distro: DataLinux Live
# Fungsi: Membuat database, user, dan tabel penjualan
# =====================================================

set -e

echo "======================================"
echo "   SETUP POSTGRESQL DATALINUX"
echo "======================================"

# Memastikan script dijalankan sebagai root
if [ "$EUID" -ne 0 ]; then
    echo "Jalankan script menggunakan sudo atau sebagai root."
    exit 1
fi

# 1. Memastikan PostgreSQL tersedia
if ! command -v psql >/dev/null 2>&1; then
    echo "PostgreSQL belum terinstal."
    exit 1
fi

# 2. Mengaktifkan layanan PostgreSQL
echo "[1/4] Mengatur layanan PostgreSQL..."

systemctl enable postgresql || true

if systemctl is-system-running >/dev/null 2>&1; then
    systemctl start postgresql || true
fi

# 3. Membuat user database
echo "[2/4] Membuat user database..."

runuser -u postgres -- psql -v ON_ERROR_STOP=1 <<'SQL'
SELECT 'CREATE ROLE datalinux_user LOGIN PASSWORD ''datalinux123'''
WHERE NOT EXISTS (
    SELECT FROM pg_roles WHERE rolname = 'datalinux_user'
)
\gexec

ALTER ROLE datalinux_user WITH LOGIN PASSWORD 'datalinux123';
SQL

# 4. Membuat database
echo "[3/4] Membuat database..."

if ! runuser -u postgres -- psql -tAc \
    "SELECT 1 FROM pg_database WHERE datname='datalinux_db'" | grep -q 1; then
    runuser -u postgres -- createdb -O datalinux_user datalinux_db
fi

# 5. Membuat tabel penjualan
echo "[4/4] Membuat tabel penjualan..."

runuser -u postgres -- psql -d datalinux_db -v ON_ERROR_STOP=1 <<'SQL'

CREATE TABLE IF NOT EXISTS penjualan (
    transaction_id VARCHAR(50) PRIMARY KEY,
    tanggal DATE,
    nama_produk VARCHAR(150),
    kategori VARCHAR(100),
    jumlah_terjual INTEGER,
    harga_satuan NUMERIC(12,2),
    total_pendapatan NUMERIC(14,2),
    lokasi_toko VARCHAR(100),
    metode_pembayaran VARCHAR(50)
);

GRANT ALL PRIVILEGES ON TABLE penjualan TO datalinux_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO datalinux_user;

SQL

echo "======================================"
echo " SETUP POSTGRESQL BERHASIL!"
echo "======================================"
echo "Database : datalinux_db"
echo "User     : datalinux_user"
echo "Tabel    : penjualan"
echo "======================================"
