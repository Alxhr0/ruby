#!/usr/bin/env bash

source /tmp/scripts/assets/live.nu

x mkdir /usr/lib/dracut/dracut.conf.d/
x ^printf "systemdsystemconfdir=/etc/systemd/system\nsystemdsystemunitdir=/usr/lib/systemd/system\n" | ^tee /usr/lib/dracut/dracut.conf.d/30-bootcrew-fix-bootc-module.conf
x ^printf 'reproducible=yes\nhostonly=no\ncompress=zstd\nadd_dracutmodules+=" bootc "' | ^tee /usr/lib/dracut/dracut.conf.d/30-bootcrew-bootc-container-build.conf
x dracut --force $"(^find /usr/lib/modules -maxdepth 1 -type d | grep -v -E "*.img" | tail -n 1)/initramfs.img"
