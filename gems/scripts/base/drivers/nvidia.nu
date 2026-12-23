#!/usr/bin/env bash

source ../../assets/live.nu
source ../../assets/package.nu


let NVIDIA = [
    nvidia-driver
    nvidia-kernel-open-dkms
    nvidia-driver-cuda
]

pkgin $NVIDIA
