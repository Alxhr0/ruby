#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

let PACKAGES = [
    build-essential
]

pkgrm $PACKAGES
pkgarm

x gtk-update-icon-cache

# Remove SSH keys
for key in (glob "/etc/ssh/{*_key,*.pub}") {
    x rm -v $key
}

# Keep the dpkg database with the image instead of in /var
if ("/var/lib/dpkg" | path type) == "dir" {
    ^mkdir -p /usr/lib/sysimage
    ^mv /var/lib/dpkg /usr/lib/sysimage/dpkg
}

"L+ /var/lib/dpkg - - - - /usr/lib/sysimage/dpkg\n"
| ^install -Dm644 /dev/stdin /usr/lib/tmpfiles.d/dpkg.conf

for item in (glob "/tmp/*") {
    do -i { ^rm -rf $item }
}

^find /var -mindepth 1 -maxdepth 1 -type d '!' -name cache -exec rm -rf '{}' +
^find /var/cache -mindepth 1 -maxdepth 1 -type d -exec rm -rf '{}' +
