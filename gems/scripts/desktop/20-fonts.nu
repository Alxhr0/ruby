#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

let FONTS = [
    "fonts-noto-*"
    fonts-jetbrains-mono
]

pkgin $FONTS 

let NERD_FONTS = [
    Iosevka
    IosevkaTerm
    JetBrainsMono
]

let LATEST_VERSION = resolve_latest_version "ryanoasis/nerd-fonts"

for font in $NERD_FONTS {
    x wget $"https://github.com/ryanoasis/nerd-fonts/releases/download/($LATEST_VERSION)/($font).tar.xz" -P /tmp
    x mkdir $"/usr/share/fonts/($font)"
    x tar -xvf $"/tmp/($font).tar.xz" -C $"/usr/share/fonts/($font)"
}