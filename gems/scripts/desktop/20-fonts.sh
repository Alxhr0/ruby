#!/usr/bin/env bash

set -ouex pipefail

FONTS=(
    fonts-noto-*
    fonts-jetbrains-mono
)
q
DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${FONTS[@]}"

NERD_FONTS=(
    Iosevka
    IosevkaTerm
    JetBrainsMono
)

LATEST_VERSION=$(curl -s https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest | jq -r .tag_name)

for font in "${NERD_FONTS[@]}"; do
    wget https://github.com/ryanoasis/nerd-fonts/releases/download/"${LATEST_VERSION}"/"${font}".tar.xz -P /tmp
    mkdir -pv /usr/share/fonts/"${font}"
    tar -xvf /tmp/"${font}".tar.xz -C /usr/share/fonts/"${font}"
done