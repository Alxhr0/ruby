#!/usr/bin/env nu

source ./live.nu

def pkgin [ package: list<string> ] {
    DEBIAN_FRONTEND=noninteractive x apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y ...$package
}

def pkgrm [ package: list<string> ] {
    DEBIAN_FRONTEND=noninteractive x apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y ...$package
}

def pkgarm [] {
    DEBIAN_FRONTEND=noninteractive x apt autoremove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
}

def pkgpurge [ package: list<string> ] {
    DEBIAN_FRONTEND=noninteractive x apt purge -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y ...$package
}

def pkgup [] {
    x apt update
}

def pkgupg [] {
    DEBIAN_FRONTEND=noninteractive x apt upgrade -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y
}

def pkgclean [] {
    x apt clean -y
}
