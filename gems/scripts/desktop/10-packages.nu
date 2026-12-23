#!/usr/bin/env bash

source ../assets/live.nu
source ../assets/package.nu

if (^dpkg -s firefox-esr | complete).exit_code == 0 {
   pkgpurge [firefox-esr]
}

let VESKTOP_LATEST_VERSION = (http get https://api.github.com/repos/Vencord/Vesktop/releases/latest | get tag_name | str replace "v" "")

x wget $"https://github.com/Vencord/Vesktop/releases/download/v($VESKTOP_LATEST_VERSION)/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb" -P /tmp
x wget https://mega.nz/linux/repo/Debian_testing/amd64/megasync-Debian_testing_amd64.deb -P /tmp
x wget https://mega.nz/linux/repo/Debian_testing/amd64/dolphin-megasync-Debian_testing_amd64.deb -P /tmp

let VERSION_CODENAME = (open /etc/os-release | lines | parse "{key}={value}" | where key == "VERSION_CODENAME" | get value.0)
let GHOSTTY_LATEST_VERSION = (http get https://api.github.com/repos/mkasberg/ghostty-ubuntu/releases/latest | get tag_name)
let GHOSTTY_FILE_VERSION = ($GHOSTTY_LATEST_VERSION | str replace "-ppa" ".ppa")

x wget $"https://github.com/mkasberg/ghostty-ubuntu/releases/download/($GHOSTTY_LATEST_VERSION)/ghostty_($GHOSTTY_FILE_VERSION)_amd64_($VERSION_CODENAME).deb" -P /tmp

let PACKAGES = [
    steam
    virt-manager
    qemu-system
    kitty
    floorp
    $"/tmp/vesktop_($VESKTOP_LATEST_VERSION)_amd64.deb"
    $"/tmp/ghostty_($GHOSTTY_FILE_VERSION)_amd64_($VERSION_CODENAME).deb"
    /tmp/megasync-Debian_testing_amd64.deb
    /tmp/dolphin-megasync-Debian_testing_amd64.deb
]

pkgin $PACKAGES

x systemctl enable libvirtd
