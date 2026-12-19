#!/usr/bin/env bash

set -ouex pipefail

NVIDIA=(
    nvidia-driver
    nvidia-kernel-open-dkms
    nvidia-driver-cuda
)

apt install -y "${NVIDIA[@]}"
