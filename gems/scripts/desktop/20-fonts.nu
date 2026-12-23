#!/usr/bin/env bash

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

let LATEST_VERSION = (http get https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest | get tag_name)

for font in $NERD_FONTS {
    x wget $"https://github.com/ryanoasis/nerd-fonts/releases/download/($LATEST_VERSION)/($font).tar.xz" -P /tmp
    x mkdir $"/usr/share/fonts/($font)"
    x tar -xvf $"/tmp/($font).tar.xz" -C $"/usr/share/fonts/($font)"
}