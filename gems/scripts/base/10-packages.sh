#!/usr/bin/env bash

set -ouex pipefail

CORE_PKGS=(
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
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${CORE_PKGS[@]}"

PKGS=(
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
)

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PKGS[@]}"

echo "Installing Pacstall."

echo -e "y\n" | bash -c "$(curl -fsSL https://pacstall.dev/q/install)"
pacstall -A "https://github.com/alxhr0/aurora"


DEBIAN_FRONTEND=noninteractive pacstall --quiet --nosandbox --disable-prompts -I hourglass
