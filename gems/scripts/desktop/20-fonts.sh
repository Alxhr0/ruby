#!/usr/bin/env bash

set -ouex pipefail


FONTS=(
    fonts-noto-*
    fonts-jetbrains-mono
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${FONTS[@]}"

wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/IosevkaTerm.tar.xz -P /tmp
mkdir -pv /usr/share/fonts/iosevkaterm
tar -xvf /tmp/IosevkaTerm.tar.xz -C /usr/share/fonts/iosevkaterm

wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/Iosevka.tar.xz -P /tmp
mkdir -pv /usr/share/fonts/iosevka
tar -xvf /tmp/Iosevka.tar.xz -C /usr/share/fonts/iosevka

wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.tar.xz -P /tmp
mkdir -pv /usr/share/fonts/jetbrains
tar -xvf /tmp/JetBrainsMono.tar.xz -C /usr/share/fonts/jetbrains