#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

# Sync repos again in case a mirror sync is in progress
pkgup

let PACKAGES = [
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
    libnotify-bin
]

pkgin $PACKAGES

# Remove PackageKit backend for Discover
x ^rm -v /usr/lib/x86_64-linux-gnu/qt6/plugins/discover/packagekit-backend.so /usr/lib/x86_64-linux-gnu/qt6/plugins/discover-notifier/DiscoverPackageKitNotifier.so

#DEBIAN_FRONTEND=noninteractive x pacstall --quiet --nosandbox --disable-prompts -I kf6-servicemenus-imagetools deepinv20-white-cursors-git

let REMOVE_PACKAGES = [
    konqueror
    kfind
    kwrite
    build-essential
]

pkgrm $REMOVE_PACKAGES

x systemctl enable plasmalogin
