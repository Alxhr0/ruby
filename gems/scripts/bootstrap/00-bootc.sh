#!/usr/bin/env bash

set -ouex pipefail

install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://quinn.tarxz.zip/gems/repo.gpg | gpg --dearmor -o /etc/apt/keyrings/gems.gpg
echo "deb [signed-by=/etc/apt/keyrings/gems.gpg arch=amd64] https://quinn.tarxz.zip/gems sid main" | tee /etc/apt/sources.list.d/gems.list

apt update

DEBIAN_FRONTEND=noninteractive apt install -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" -y bootc