#!/usr/bin/env bash

source ../assets/live.nu
source ../assets/package.nu

let CORE_PKGS = [
    btrfs-progs
    bubblewrap
    dosfstools
    e2fsprogs
    fdisk
    libnss-resolve
    libnss-myhostname
    openssh-server
    skopeo
    podman
    systemd
    systemd-boot*
    systemd-resolved
    xfsprogs
    libostree-dev
    sudo
    network-manager
    snapd
    flatpak
    jq
    yq
    ostree
    locales-all
    locales
    vim
    curl
    gpg
    kmscon
    just
    dialog
    plymouth
]

pkgin $CORE_PKGS

let PKGS = [
    fastfetch
    hyfetch
    eza
    bat
    btop
    htop
    wget
    distrobox
    zoxide
    fd-find
]

pkgin $PKGS

x echo "Installing Pacstall."

x bash -c 'echo -e "y\n" | bash -c "$(curl -fsSL https://pacstall.dev/q/install)"'
x pacstall -A "https://github.com/alxhr0/aurora"

DEBIAN_FRONTEND=noninteractive x pacstall --quiet --nosandbox --disable-prompts -I hourglass
