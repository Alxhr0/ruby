#!/usr/bin/env bash

set -ouex pipefail
source /tmp/scripts/assets/package.sh

install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://quinn.tarxz.zip/gems/repo.gpg | gpg --dearmor -o /etc/apt/keyrings/gems.gpg
echo "deb [signed-by=/etc/apt/keyrings/gems.gpg arch=amd64] https://quinn.tarxz.zip/gems sid main" | tee /etc/apt/sources.list.d/gems.list

pkgup

pkgin bootc