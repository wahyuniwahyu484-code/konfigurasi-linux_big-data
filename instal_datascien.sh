
#!/bin/bash

# =====================================================
# INSTALL DATA SCIENCE
# Distro: DataLinux
# Fungsi: Instalasi aplikasi dan library Data Science
# =====================================================

set -e

echo "======================================"
echo "   INSTALASI DATA SCIENCE DATALINUX"
echo "======================================"

# 1. Update repository Linux
echo "[1/7] Memperbarui repository..."
apt-get update

# 2. Instal aplikasi utama
echo "[2/7] Menginstal aplikasi utama..."

DEBIAN_FRONTEND=noninteractive apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    r-base \
    postgresql \
    postgresql-contrib \
    graphviz

# 3. Membuat direktori DataLinux
echo "[3/7] Membuat direktori..."

mkdir -p /opt/datalinux
mkdir -p /opt/datalinux/datasets
mkdir -p /home/datalinux/Demo_DataScience

# 4. Membuat Python Virtual Environment
echo "[4/7] Membuat Python Virtual Environment..."

python3 -m venv /opt/datalinux/venv

# 5. Menginstal library Data Science
echo "[5/7] Menginstal library Python..."

/opt/datalinux/venv/bin/pip install --upgrade pip

/opt/datalinux/venv/bin/pip install \
    jupyterlab \
    ipykernel \
    pandas \
    numpy \
    scipy \
    scikit-learn \
    matplotlib \
    seaborn \
    pyspark

# 6. Mendaftarkan kernel Python ke Jupyter
echo "[6/7] Mengatur Jupyter Notebook..."

/opt/datalinux/venv/bin/python -m ipykernel install \
    --prefix=/usr/local \
    --name=datalinux \
    --display-name="Python (DataLinux)"

# Membuat shortcut perintah
ln -sf /opt/datalinux/venv/bin/jupyter /usr/local/bin/jupyter
ln -sf /opt/datalinux/venv/bin/jupyter-lab /usr/local/bin/jupyter-lab

# 7. Mengatur Java untuk Apache Spark
echo "[7/7] Mengatur Java..."

cat > /etc/profile.d/datalinux.sh <<'EOF'
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH="/opt/datalinux/venv/bin:$PATH"
EOF

chmod +x /etc/profile.d/datalinux.sh

echo "======================================"
echo " INSTALASI DATALINUX BERHASIL!"
echo "======================================"

echo "Aplikasi yang disiapkan:"
echo "- Python"
echo "- R"
echo "- JupyterLab"
echo "- PostgreSQL"
echo "- Apache Spark melalui PySpark"
echo "- Pandas, NumPy, SciPy"
echo "- Scikit-learn"
echo "- Matplotlib dan Seaborn"

