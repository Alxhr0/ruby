#!/usr/bin/env bash

set -ouex pipefail

PACKAGES=(
    build-essential
)

DEBIAN_FRONTEND=noninteractive apt remove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y "${PACKAGES[@]}"
DEBIAN_FRONTEND=noninteractive apt autoremove -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y

gtk-update-icon-cache

# Remove SSH keys
rm -v /etc/ssh/*_key /etc/ssh/*.pub

# Keep the dpkg database with the image instead of in /var
if [[ -d /var/lib/dpkg && ! -L /var/lib/dpkg ]]; then
    mkdir -p /usr/lib/sysimage
    mv /var/lib/dpkg /usr/lib/sysimage/dpkg
fi

install -Dm644 /dev/stdin /usr/lib/tmpfiles.d/dpkg.conf <<'EOF'
L+ /var/lib/dpkg - - - - /usr/lib/sysimage/dpkg
EOF

rm -rf /tmp/* || true
rm -rf /tmp/* || true
find /var/* -maxdepth 0 -type d \! -name cache -exec rm -fr {} \;
find /var/cache/* -maxdepth 0 -type d -exec rm -fr {} \;
