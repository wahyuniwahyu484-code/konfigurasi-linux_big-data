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
