#!/bin/bash

# Buat direktori output jika belum ada
mkdir -p osboot

echo "Downloading Linux Kernel 6.1.1..."
wget -q --show-progress https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.1.tar.xz

echo "Extracting kernel..."
tar -xf linux-6.1.1.tar.xz

cd linux-6.1.1

# Menggunakan default config
make defconfig

# Mengaktifkan module FUSE di kernel config
sed -i 's/# CONFIG_FUSE_FS is not set/CONFIG_FUSE_FS=y/' .config

# Menjawab semua prompt dengan default secara otomatis
make olddefconfig

echo "Compiling Kernel... This may take a while."
# Jika proses make gagal, script akan berhenti di sini
if ! make -j4; then
    echo "================================================="
    echo "ERROR: Kompilasi gagal! Scroll ke atas untuk melihat error aslinya."
    echo "Folder linux-6.1.1 TIDAK dihapus agar kamu bisa cek log-nya."
    echo "================================================="
    exit 1
fi

# Pindahkan hasil build ke folder osboot jika berhasil
if [ -f arch/x86/boot/bzImage ]; then
    cp arch/x86/boot/bzImage ../osboot/
    echo "bzImage berhasil dipindahkan."
    
    cd ..
    # Clean up sisa build hanya jika bzImage berhasil dibuat
    rm -rf linux-6.1.1 linux-6.1.1.tar.xz
    echo "Kernel compiled successfully!"
else
    echo "ERROR: bzImage tidak ditemukan setelah kompilasi."
    exit 1
fi
