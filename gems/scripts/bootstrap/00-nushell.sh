#!/usr/bin/env bash

set -xeuo pipefail

apt update

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y curl jq wget

LATEST_VERSION=$(curl -s https://api.github.com/repos/nushell/nushell/releases/latest | jq -r .tag_name)

wget https://github.com/nushell/nushell/releases/download/"${LATEST_VERSION}"/nu-"${LATEST_VERSION}"-x86_64-unknown-linux-gnu.tar.gz -P /tmp

cd /tmp

mkdir -pv /usr/lib/nushell/plugins
tar -xvf /tmp/nu-"${LATEST_VERSION}"-x86_64-unknown-linux-gnu.tar.gz

mv -v nu-"${LATEST_VERSION}"-x86_64-unknown-linux-gnu/nu /usr/bin/nu
mv -v nu-"${LATEST_VERSION}"-x86_64-unknown-linux-gnu/nu_plugin* /usr/lib/nushell/plugins
