#!/usr/bin/env nu

source ../../assets/package.nu
source ../../assets/live.nu

let PKGS = [
    kernel-pika-nvidia
    firmware-linux
    firmware-linux-nonfree
    firmware-misc-nonfree
    firmware-realtek
    firmware-iwlwifi
    firmware-atheros
    intel-microcode
    amd64-microcode
]

pkgin $PKGS
pkgclean
