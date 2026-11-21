#!/bin/bash
# editbootconfig hook
# Chroots in to reuse the same postinst.d/zz-minix-uinitrd hook that
# regenerates the uInitrd on the device itself for future kernel updates.
set -eu -o pipefail

boot_dir=boot
kver=
for f in "$boot_dir"/initrd.img-*; do
    kver=${f#"$boot_dir"/initrd.img-}
done
if [ -z "$kver" ]; then
    echo "No $boot_dir/initrd.img-* found, cannot build uInitrd" >&2
    exit 1
fi

chroot . /etc/kernel/postinst.d/zz-minix-uinitrd "$kver"

exit 0
