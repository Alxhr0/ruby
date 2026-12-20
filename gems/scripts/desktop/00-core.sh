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
    akonadi-backend-mysql
    kdepim-runtime
    kdepim-addons
    merkuro
    ark
    klassy
    plasma-widgets-addons
    kde-config-tablet
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"

# Remove PackageKit backend for Discover
rm -v /usr/lib/x86_64-linux-gnu/qt6/plugins/discover/packagekit-backend.so /usr/lib/x86_64-linux-gnu/qt6/plugins/discover-notifier/DiscoverPackageKitNotifier.so

DEBIAN_FRONTEND=noninteractive pacstall --quiet --nosandbox --disable-prompts -I kf6-servicemenus-imagetools deepinv20-white-cursors-git

REMOVE_PACKAGES=(
    konqueror
    kfind
    kwrite
)

DEBIAN_FRONTEND=noninteractive apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${REMOVE_PACKAGES[@]}"

systemctl enable plasmalogin
