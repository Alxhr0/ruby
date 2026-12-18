#!/usr/bin/env bash

set -ouex pipefail

# Sync repos again in case a mirror sync is in progress
apt update

PACKAGES=(
    kde-plasma-desktop
    dolphin
    konsole
    kate
    gwenview
    okular
    plasma-discover
    plasma-discover-backend-flatpak
    #plasma-discover-backend-snap # Causes Discover to crash for some reason..
    plasma-discover-backend-fwupd
    plasma-login-manager
    plasma-workspace-wallpapers
    #klassy
)

apt install -t experimental -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"


pacstall --quiet --nosandbox --disable-prompts -I kf6-servicemenus-imagetools deepinv20-white-cursors-git

REMOVE_PACKAGES=(
    konqueror
    kfind
)

apt remove  -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${REMOVE_PACKAGES[@]}"

systemctl enable plasmalogin