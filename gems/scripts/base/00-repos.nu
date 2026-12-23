#!/usr/bin/env bash

source ../assets/live.nu
source ../assets/package.nu

x sed -i -E '/^Components:/{/contrib/!s/$/ contrib non-free non-free-firmware/}' /etc/apt/sources.list.d/debian.sources

x dpkg --add-architecture i386

pkgup

pkgin [gpg curl wget]

x wget https://developer.download.nvidia.com/compute/cuda/repos/debian13/x86_64/cuda-keyring_1.1-1_all.deb -P /tmp
pkgin [/tmp/cuda-keyring_1.1-1_all.deb]

x echo 'deb http://download.opensuse.org/repositories/home:/paulmcauley/Debian_Unstable/ /' | ^tee /etc/apt/sources.list.d/home:paulmcauley.list
x curl -fsSL https://download.opensuse.org/repositories/home:paulmcauley/Debian_Unstable/Release.key | ^gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/home_paulmcauley.gpg

x curl -fsSL https://ppa.floorp.app/KEY.gpg | gpg --dearmor -o /usr/share/keyrings/Floorp.gpg
x curl -sS --compressed -o /etc/apt/sources.list.d/Floorp.list "https://ppa.floorp.app/Floorp.list"

pkgup
pkgupg
