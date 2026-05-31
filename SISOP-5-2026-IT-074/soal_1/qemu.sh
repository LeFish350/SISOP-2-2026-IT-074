#!/bin/bash
 
KERNEL="osboot/bzImage"
SINGLE="osboot/single.gz"
MULTI="osboot/multi.gz"
ISO="osboot/farewell.iso"
NET_ARGS="-netdev user,id=net0 -device e1000,netdev=net0"
 
if [ "$1" = "--single" ]; then
    qemu-system-x86_64 \
        -kernel "$KERNEL" -initrd "$SINGLE" \
        -append "console=ttyS0 quiet net.ifnames=0" \
        -nographic -m 512M $NET_ARGS
 
elif [ "$1" = "--multi" ]; then
    qemu-system-x86_64 \
        -kernel "$KERNEL" -initrd "$MULTI" \
        -append "console=ttyS0 quiet net.ifnames=0" \
        -nographic -m 512M $NET_ARGS
 
elif [ "$1" = "--all" ]; then
    qemu-system-x86_64 \
        -cdrom "$ISO" -m 512M $NET_ARGS \
        -serial stdio -display none -boot d
 
else
    echo "Usage: $0 [--single | --multi | --all]"
fi
