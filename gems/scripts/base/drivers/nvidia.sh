#!/usr/bin/env bash

set -ouex pipefail

NVIDIA=(
    nvidia-open-driver-next-signed-kmp-default
    nvidia-gl-next
    nvidia-driver-selinux
    nvidia-compute-next
    nvidia-compute-utils-next
    libnvidia-ml-next
    libnvidia-gpucomp-next
    nvidia-gl-next
    nvidia-video-next
    nvidia-persistenced-next
    nvidia-modprobe-next
    libnvidia-egl-x111-32bit
    nvidia-gl-next-32bit
    nvidia-video-next-32bit
    libnvidia-egl-gbm1-32bit
    libnvidia-egl-wayland1-32bit
    libnvidia-gpucomp-next-32bit
)

zypper -n in -y -l "${NVIDIA[@]}"