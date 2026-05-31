#!/bin/bash

set -e

mkdir -p multi_fs
cd multi_fs

mkdir -p bin dev proc sys etc tmp root
mkdir -p home/henn home/hann home/viii home/kids

echo "[*] Downloading BusyBox..."
wget -q --show-progress \
    https://www.busybox.net/downloads/binaries/1.35.0-x86_64-linux-musl/busybox \
    -O bin/busybox
chmod +x bin/busybox

cd bin
for prog in $(./busybox --list); do
    ln -sf busybox "$prog" 2>/dev/null || true
done
cd ..

cat > etc/passwd << 'EOF'
root:x:0:0:root:/root:/bin/sh
henn:x:1000:1000:henn:/home/henn:/bin/sh
hann:x:1001:1001:hann:/home/hann:/bin/sh
viii:x:1002:1002:viii:/home/viii:/bin/sh
kids:x:1003:1003:kids:/home/kids:/bin/sh
EOF

cat > etc/group << 'EOF'
root:x:0:root
henn:x:1000:henn
hann:x:1001:hann,viii,kids
viii:x:1002:viii,kids
kids:x:1003:henn,hann,viii,kids
EOF

ROOT_HASH=$(openssl passwd -6 "root123")
HENN_HASH=$(openssl passwd -6 "henn123")
HANN_HASH=$(openssl passwd -6 "hann123")
VIII_HASH=$(openssl passwd -6 "viii123")
KIDS_HASH=$(openssl passwd -6 "kids123")

cat > etc/shadow << EOF
root:${ROOT_HASH}:19000:0:99999:7:::
henn:${HENN_HASH}:19000:0:99999:7:::
hann:${HANN_HASH}:19000:0:99999:7:::
viii:${VIII_HASH}:19000:0:99999:7:::
kids:${KIDS_HASH}:19000:0:99999:7:::
EOF
chmod 640 etc/shadow

cat > etc/banner << 'EOF'
  ___                          _ _ 
 | __| __ _ _ _ _____ __ _____| | |
 | _| / _` | '_/ -_) V  V / -_) | |
 |_|  \__,_|_| \___|\_/\_/\___|_|_|
  ____            _         
 |  _ \ __ _ _ __| |_ _   _ 
 | |_) / _` | '__| __| | | |
 |  __/ (_| | |  | |_| |_| |
 |_|   \__,_|_|   \__|\__, |
                       |___/ 
EOF

cat > etc/profile << 'EOF'
cat /etc/banner
echo ""
echo "Welcome, $(whoami)."
echo ""
EOF

echo "Farewell Party OS - Multi User Mode" > etc/motd

cat > init << 'EOF'
#!/bin/sh

mount -t proc     none /proc
mount -t sysfs    none /sys
mount -t devtmpfs none /dev 2>/dev/null || mdev -s

hostname farewell-party

chown -R 1000:1000 /home/henn
chown -R 1001:1001 /home/hann
chown -R 1002:1002 /home/viii
chown -R 1003:1001 /home/kids
chown -R 0:0       /root

chmod 700  /root
chmod 750  /home/henn
chmod 755  /home/hann
chmod 755  /home/viii
chmod 775  /home/kids
chmod 1777 /tmp

sleep 1
ifconfig lo 127.0.0.1 up 2>/dev/null
ifconfig eth0 up 2>/dev/null
# QEMU user-mode network selalu pakai subnet 10.0.2.x
# Gateway: 10.0.2.2, DNS: 10.0.2.3
ifconfig eth0 10.0.2.15 netmask 255.255.255.0
route add default gw 10.0.2.2
echo "nameserver 10.0.2.3" > /etc/resolv.conf

exec setsid cttyhack /bin/login
EOF
chmod +x init

cat > bin/party << 'EOF'
#!/bin/sh
USAGE="Usage: party [install|remove] <package_name>"
case "$1" in
    install)
        [ -z "$2" ] && echo "$USAGE" && exit 1
        echo "[party] Installing '$2'..."
        wget --no-check-certificate "https://example.com/packages/$2" \
             -O "/tmp/$2" 2>/dev/null \
        && echo "[party] '$2' installed." \
        || echo "[party] '$2' recorded (demo mode)."
        ;;
    remove)
        [ -z "$2" ] && echo "$USAGE" && exit 1
        rm -f "/tmp/$2" && echo "[party] '$2' removed." \
        || echo "[party] Package not found."
        ;;
    *)
        echo "$USAGE"; exit 1 ;;
esac
EOF
chmod +x bin/party

echo "[*] Compressing multi-user filesystem..."
cp ../program_fuse bin/program_fuse
chmod +x bin/program_fuse
find . | cpio -o -H newc 2>/dev/null | gzip > ../osboot/multi.gz

cd ..
rm -rf multi_fs

echo "[OK] Multi-user filesystem created: osboot/multi.gz"
