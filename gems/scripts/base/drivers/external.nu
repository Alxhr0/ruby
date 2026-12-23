#!/usr/bin/env nu

source ../../assets/live.nu
source ../../assets/package.nu


let PACKAGES = [
    solaar
    openrgb
]

pkgin $PACKAGES
