#!/usr/bin/env bash

set -ouex pipefail

apt update -y


apt install -y git curl make cargo build-essential go-md2man libzstd-dev pkgconf dracut libostree-dev ostree libclang-dev

# renovate: datasource=github-tags depName=bootc-dev/bootc
BOOTC_VERSION="v1.17.6"

mkdir -pv src
cd src

git clone --depth 1 --branch ${BOOTC_VERSION} "https://github.com/bootc-dev/bootc.git" bootc
cd bootc
 
# bootc's release profile keeps debug info for split debuginfo packages, which we don't build.
export CARGO_PROFILE_RELEASE_DEBUG=false

CARGO_OPTIONS=()


make bin CARGO_OPTIONS="${CARGO_OPTIONS[*]}" install-all DESTDIR=/output DISABLE_DOCS=1

