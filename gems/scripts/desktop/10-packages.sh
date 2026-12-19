#!/usr/bin/env bash

set -ouex pipefail


if dpkg -s firefox-esr &>/dev/null; then
    DEBIAN_FRONTEND=noninteractive apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y firefox-esr
fi

wget https://github.com/Vencord/Vesktop/releases/download/v1.7.2/vesktop_1.7.2_amd64.deb  -P /tmp
wget https://mega.nz/linux/repo/Debian_testing/amd64/megasync-Debian_testing_amd64.deb -P /tmp
wget https://mega.nz/linux/repo/Debian_testing/amd64/dolphin-megasync-Debian_testing_amd64.deb -P /tmp

PACKAGES=(
    steam
    virt-manager
    qemu-system
    kitty
    floorp
    /tmp/vesktop_1.7.2_amd64.deb
    /tmp/megasync-Debian_testing_amd64.deb
    /tmp/dolphin-megasync-Debian_testing_amd64.deb
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"


systemctl enable libvirtd
