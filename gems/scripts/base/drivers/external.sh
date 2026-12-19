#!/usr/bin/env bash

set -ouex pipefail

PACKAGES=(
    solaar
    openrgb
)

DEBIAN_FRONTEND=noninteractive apt install -y "${PACKAGES[@]}"
