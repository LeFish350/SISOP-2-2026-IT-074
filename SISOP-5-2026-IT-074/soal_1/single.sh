#!/bin/bash
 
# ============================================================
# single.sh — Single-User Filesystem Builder
# Soal 1 Farewell Party — SISOP Modul 5 2026
# ============================================================
 
set -e
 
mkdir -p single_fs
cd single_fs
 
# ── Struktur direktori ───────────────────────────────────────
mkdir -p bin dev proc sys etc tmp root
 
# ── BusyBox static binary ────────────────────────────────────
echo "[*] Downloading BusyBox..."
wget -q --show-progress \
    https://www.busybox.net/downloads/binaries/1.35.0-x86_64-linux-musl/busybox \
    -O bin/busybox
chmod +x bin/busybox
 
# Buat symlink untuk semua applet BusyBox
cd bin
for prog in $(./busybox --list); do
    ln -sf busybox "$prog" 2>/dev/null || true
done
cd ..
 
# ── /etc/passwd & /etc/group (agar whoami return "root") ─────
cat > etc/passwd << 'EOF'
root:x:0:0:root:/root:/bin/sh
EOF
 
cat > etc/group << 'EOF'
root:x:0:root
EOF
 
# ── Script init ──────────────────────────────────────────────
cat > init << 'EOF'
#!/bin/sh
 
# Mount virtual filesystems
mount -t proc     none /proc
mount -t sysfs    none /sys
mount -t devtmpfs none /dev 2>/dev/null || mdev -s
 
# Hostname
hostname single-user-os
 
# Masuk sebagai root langsung (single-user: tidak perlu login, tidak ada banner)
exec setsid cttyhack /bin/sh
EOF
chmod +x init
 
# ── Kompresi menjadi initramfs ───────────────────────────────
echo "[*] Compressing single-user filesystem..."
find . | cpio -o -H newc 2>/dev/null | gzip > ../osboot/single.gz
 
cd ..
rm -rf single_fs
 
echo "[OK] Single-user filesystem created: osboot/single.gz"
