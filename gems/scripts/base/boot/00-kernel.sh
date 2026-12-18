#!/usr/bin/env bash

set -ouex pipefail

PKGS=(
    linux-image-generic
    linux-headers-generic
    firmware-linux
)

apt install -y "${PKGS[@]}"
apt clean -y