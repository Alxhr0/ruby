#!/usr/bin/env bash

source ../assets/live.nu
source ../assets/package.nu

x install -m 0755 -d /etc/apt/keyrings
x curl -fsSL https://quinn.tarxz.zip/gems/repo.gpg | gpg --dearmor -o /etc/apt/keyrings/gems.gpg
x echo "deb [signed-by=/etc/apt/keyrings/gems.gpg arch=amd64] https://quinn.tarxz.zip/gems sid main" | ^tee /etc/apt/sources.list.d/gems.list

pkgup

pkgin [ bootc ]