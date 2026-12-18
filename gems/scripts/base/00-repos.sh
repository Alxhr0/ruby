#!/usr/bin/env bash

set -ouex pipefail

sed -i -E '/^Components:/{/contrib/!s/$/ contrib non-free non-free-firmware/}' /etc/apt/sources.list.d/debian.sources
sed -i 's/Suites: unstable/Suites: unstable experimental/g' /etc/apt/sources.list.d/debian.sources

dpkg --add-architecture i386

apt update

apt install -y gpg curl

echo 'deb http://download.opensuse.org/repositories/home:/paulmcauley/Debian_Unstable/ /' | tee /etc/apt/sources.list.d/home:paulmcauley.list
curl -fsSL https://download.opensuse.org/repositories/home:paulmcauley/Debian_Unstable/Release.key | gpg --dearmor | tee /etc/apt/trusted.gpg.d/home_paulmcauley.gpg > /dev/null

apt update
apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y