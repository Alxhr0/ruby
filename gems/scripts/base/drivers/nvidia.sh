#!/usr/bin/env bash

set -ouex pipefail

NVIDIA=(
    nvidia-driver
    nvidia-kernel-open-dkms
    nvidia-driver-cuda
)

DEBIAN_FRONTEND=noninteractive apt install -y "${NVIDIA[@]}"
