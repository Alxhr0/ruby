#!/usr/bin/env bash

set -ouex pipefail
source ..//tmp/scripts/assets/package.sh

NVIDIA=(
    nvidia-driver
    nvidia-kernel-open-dkms
    nvidia-driver-cuda
)

pkgin "${NVIDIA[@]}"
