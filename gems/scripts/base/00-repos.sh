#!/usr/bin/env bash

set -ouex pipefail

sed -i -E '/^Components:/{/contrib/!s/$/ contrib non-free non-free-firmware/}' /etc/apt/sources.list.d/debian.sources

dpkg --add-architecture i386

apt update

DEBIAN_FRONTEND=noninteractive apt install -y gpg curl wget

wget https://developer.download.nvidia.com/compute/cuda/repos/debian13/x86_64/cuda-keyring_1.1-1_all.deb -P /tmp
apt install -y /tmp/cuda-keyring_1.1-1_all.deb

echo 'deb http://download.opensuse.org/repositories/home:/paulmcauley/Debian_Unstable/ /' | tee /etc/apt/sources.list.d/home:paulmcauley.list
curl -fsSL https://download.opensuse.org/repositories/home:paulmcauley/Debian_Unstable/Release.key | gpg --dearmor | tee /etc/apt/trusted.gpg.d/home_paulmcauley.gpg > /dev/null

curl -fsSL https://ppa.floorp.app/KEY.gpg | gpg --dearmor -o /usr/share/keyrings/Floorp.gpg
curl -sS --compressed -o /etc/apt/sources.list.d/Floorp.list "https://ppa.floorp.app/Floorp.list"

apt update
DEBIAN_FRONTEND=noninteractive apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
