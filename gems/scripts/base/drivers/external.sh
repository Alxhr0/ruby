#!/usr/bin/env bash

set -ouex pipefail
source ..//tmp/scripts/assets/package.sh

PACKAGES=(
    solaar
    openrgb
)

pkgin "${PACKAGES[@]}"
