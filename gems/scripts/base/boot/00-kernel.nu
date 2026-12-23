#!/usr/bin/env nu

source ../../assets/package.nu
source ../../assets/live.nu

let PKGS = [
    linux-image-generic
    linux-headers-generic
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
