#!/bin/bash
 
# ============================================================
# iso.sh — Bootable ISO Builder (FIXED)
# Soal 1 Farewell Party — SISOP Modul 5 2026
# Requirement: grub-mkrescue, xorriso
# ============================================================
 
set -e
 
# ── Cek dependency ───────────────────────────────────────────
for cmd in grub-mkrescue xorriso; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "[ERROR] '$cmd' tidak ditemukan."
        echo "Install dengan: sudo apt-get install grub2-common xorriso"
        exit 1
    fi
done
 
# ── Cek file output dari step sebelumnya ─────────────────────
for f in osboot/bzImage osboot/single.gz osboot/multi.gz; do
    if [ ! -f "$f" ]; then
        echo "[ERROR] File '$f' tidak ditemukan."
        echo "Pastikan kernel.sh, single.sh, dan multi.sh sudah dijalankan."
        exit 1
    fi
done
 
# ── Buat struktur ISO ────────────────────────────────────────
mkdir -p isodir/boot/grub
 
cp osboot/bzImage   isodir/boot/
cp osboot/single.gz isodir/boot/
cp osboot/multi.gz  isodir/boot/
 
# ── Konfigurasi GRUB ─────────────────────────────────────────
# --all mode: user memilih single atau multi dari menu GRUB
cat > isodir/boot/grub/grub.cfg << 'EOF'
set timeout=10
set default=0
 
# ── Menu: Single User ──────────────────────────────────────
menuentry "Farewell Party - Single User OS" {
    echo "Booting Single-User mode..."
    linux  /boot/bzImage console=ttyS0 quiet
    initrd /boot/single.gz
    boot
}
 
# ── Menu: Multi User ───────────────────────────────────────
menuentry "Farewell Party - Multi User OS" {
    echo "Booting Multi-User mode..."
    linux  /boot/bzImage console=ttyS0 quiet
    initrd /boot/multi.gz
    boot
}
EOF
 
# ── Generate ISO ─────────────────────────────────────────────
echo "[*] Building bootable ISO..."
grub-mkrescue -o osboot/farewell.iso isodir 2>/dev/null
 
# Cleanup
rm -rf isodir
 
echo "[OK] Bootable ISO created: osboot/farewell.iso"
