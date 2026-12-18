#!/usr/bin/env bash

set -ouex pipefail


FONTS=(
    fonts-noto-*
)

apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${FONTS[@]}"