#!/usr/bin/env bash

set -ouex pipefail

systemctl enable NetworkManager snapd snapd.apparmor

systemctl mask systemd-firstboot.service