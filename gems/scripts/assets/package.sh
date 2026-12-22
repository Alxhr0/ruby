#!/usr/bin/env bash

pkgin() {
    packages=("$@")

    DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${packages[@]}"
}

pkgrm() {
    packages=("$@")
    
    DEBIAN_FRONTEND=noninteractive apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${packages[@]}"
}

pkgarm() {
   DEBIAN_FRONTEND=noninteractive apt autoremove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
}

pkgpurge() {
    packages=("$@")
    
    DEBIAN_FRONTEND=noninteractive apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${packages[@]}"
}

pkgup() {
    apt update
}

pkgupg() {    
    DEBIAN_FRONTEND=noninteractive apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
}

pkgclean() {
    apt clean -y
}

