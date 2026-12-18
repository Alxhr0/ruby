#!/usr/bin/env bash

set -ouex pipefail


if dpkg -s firefox-esr &>/dev/null; then
    apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y firefox-esr
fi

PACKAGES=(
    steam
    virt-manager
    qemu-system
    kitty
    firefox
)

apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"


systemctl enable libvirtd
