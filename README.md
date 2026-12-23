# Tugas Orang 1: System, Remastering & Bootable ISO Engineer (v3 - Lengkap)

Folder ini telah dilengkapi untuk memenuhi seluruh persyaratan teknis Tugas Orang 1:
- Modifikasi **parameter boot kernel** (`/etc/default/grub`) & **runtime kernel** (`sysctl`).
- **Package manager** aktif dengan **mirror repository Indonesia** (`id.archive.ubuntu.com`).
- **Menghapus 7 paket bawaan** yang tidak relevan (`thunderbird`, `transmission-gtk`, `parole`, `xfburn`, `sgt-puzzles`, `hexchat`, `pidgin`).
- **Menambahkan 14 paket inti** sesuai tema (`openjdk-17-jdk`, `build-essential`, `curl`, `wget`, `git`, `unzip`, `htop`, `net-tools`, `software-properties-common`, `python3-pip`, `python3-venv`, `sqlite3`, `jq`, `tmux`).
- **Otomatisasi *first boot*** via `/usr/local/bin/datalinux-firstboot.sh` dan desktop autostart.
- **Nama, logo, wallpaper, tema gelap, dan identitas distro** (`DataLinux Live v1.0 LTS`).
- **Pengelolaan layanan `systemd`** agar boot ringan & hemat RAM.
- **Skrip verifikasi/pengujian sistem otomatis** (`07_test_sistem.sh`).

## Urutan Eksekusi di Cubic (Terminal chroot)
```bash
chmod +x *.sh
./01_setup_os_dan_kernel.sh
./02b_boot_kernel_params.sh
./03_branding_os.sh
./04_manage_systemd.sh
./05_kustomisasi_wallpaper_tema.sh
./06_setup_first_boot.sh

# [Titik Integrasi: jalankan skrip & salin Demo_DataScience/ milik Orang 2]

./07_test_sistem.sh          # Opsional: cek di chroot, wajib dijalankan lagi saat Live OS boot
./08_cleanup_sebelum_build.sh
```

## Checklist Proses Manual & Uji Coba Akhir
- [ ] Unduh base ISO (misal Xubuntu 24.04 LTS) dan buka proyek di **Cubic**.
- [ ] Tambahkan parameter boot `fsck.mode=skip transparent_hugepage=madvise mitigations=off` di tahap *ISO Boot Configuration* Cubic (jika ingin aktif juga di menu Live ISO).
- [ ] Klik *Generate ISO* di Cubic.
- [ ] Uji file `.iso` di Virtual Machine (VirtualBox/VMware, RAM min. 4 GB) dan USB Flash Drive (**Ventoy**/**Rufus**).
- [ ] Jalankan `./07_test_sistem.sh` di Live OS yang sudah booted, lalu simpan hasilnya untuk laporan.


==================================================
       PROYEK DATA SCIENCE - DATALINUX LIVE
==================================================

JUDUL:
Analisis Data Penjualan Indomaret

DESKRIPSI:
Program ini merupakan proyek Data Science pada
sistem operasi DataLinux Live.

Program digunakan untuk menganalisis dataset
penjualan Indomaret yang diperoleh dari Kaggle.

Dataset terdiri dari 4.000 baris data dan 9 kolom
yang mencakup informasi transaksi, produk,
kategori, jumlah penjualan, harga, pendapatan,
lokasi toko, dan metode pembayaran.

TOOLS DAN LIBRARY:
1. Python
2. Pandas
3. NumPy
4. Matplotlib
5. Seaborn
6. Scikit-learn
7. JupyterLab

TAHAPAN ANALISIS:
1. Membaca dataset penjualan.
2. Menampilkan informasi dataset.
3. Membersihkan data kosong.
4. Menghapus data duplikat.
5. Menghitung statistik deskriptif.
6. Menghitung total pendapatan.
7. Menganalisis pendapatan per produk.
8. Menganalisis pendapatan per kategori.
9. Menganalisis metode pembayaran.
10. Menganalisis tren penjualan harian.
11. Membuat visualisasi data.

GRAFIK YANG DIHASILKAN:
1. grafik_produk.png
   Grafik pendapatan berdasarkan produk.

2. grafik_kategori.png
   Grafik pendapatan berdasarkan kategori.

3. grafik_pembayaran.png
   Grafik persentase metode pembayaran.

4. grafik_tren_harian.png
   Grafik tren pendapatan penjualan harian.

FILE DALAM PROYEK:
1. dataset_penjualan.csv
   Dataset penjualan dari Kaggle.

2. analisis_penjualan.py
   Program Python untuk analisis data.

3. README.txt
   Dokumentasi proyek.

CARA MENJALANKAN PROGRAM:

1. Buka terminal Linux.
2. Masuk ke direktori Demo_DataScience.
3. Jalankan perintah berikut:

   python3 analisis_penjualan.py

OUTPUT:
- Grafik pendapatan produk.
- Grafik pendapatan kategori.
- Grafik metode pembayaran.
- Grafik tren penjualan harian.
- dataset_penjualan_bersih.csv

TUJUAN:
Menerapkan pengolahan, analisis, dan visualisasi
data penjualan menggunakan tools Data Science
pada sistem operasi DataLinux Live.

==================================================
              DATALINUX LIVE
==================================================

# DataLinux - Data Science & Big Data

## Deskripsi
DataLinux merupakan sistem operasi Linux yang dikembangkan untuk mendukung kegiatan Data Science dan Big Data, seperti pengolahan data, analisis, visualisasi, dan Machine Learning.

## Tools yang Digunakan
- Python 3
- JupyterLab
- Pandas
- NumPy
- SciPy
- Scikit-learn
- Matplotlib
- Seaborn
- PostgreSQL
- Apache Spark (PySpark)
- R

## Demo Project: Analisis Data Penjualan

Demo ini menggunakan dataset penjualan sebanyak 4.000 baris data.

### Fitur Demo
1. Membaca dataset CSV menggunakan Pandas.
2. Mengolah dan membersihkan data.
3. Menganalisis pendapatan berdasarkan kategori produk.
4. Membuat visualisasi data.
5. Membuat prediksi pendapatan menggunakan Linear Regression.
6. Menyimpan dan membaca data melalui PostgreSQL.

## Struktur Folder
```text
Demo_DataScience/
├── dataset_penjualan.csv
├── jupyter_book.ipynb
└── analis_penjualan.py
```

## Cara Menjalankan Demo

1. Buka JupyterLab.
2. Buka file `jupyter_book.ipynb`.
3. Jalankan setiap cell secara berurutan.
4. Amati hasil analisis dan visualisasi.
5. Pastikan PostgreSQL sudah aktif jika ingin menjalankan bagian database.

## Database PostgreSQL

- Nama database: database_penjualan
- Nama tabel: penjualan
- Jumlah data: 4.000 baris

## Machine Learning

Model yang digunakan adalah Linear Regression untuk memprediksi total pendapatan berdasarkan jumlah produk terjual dan harga satuan.

## Pengembang
Tim Pengembang DataLinux - (Data Science Stack, Database & Demo Engineer).

