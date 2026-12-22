#!/usr/bin/env bash

source ..//tmp/scripts/assets/package.sh

set -ouex pipefail

PKGS=(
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
)

pkgin "${PKGS[@]}"
pkgclean
