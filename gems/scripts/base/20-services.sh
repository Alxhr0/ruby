#!/usr/bin/env bash

set -ouex pipefail

ls -l /usr/lib/systemd/system/setup-nix.service

systemctl enable NetworkManager snapd snapd.apparmor setup-nix

systemctl disable getty@.service
systemctl enable kmsconvt@.service

systemctl disable sshd

systemctl mask libvirtd-tls.socket libvirtd-tcp.socket
systemctl mask systemd-firstboot.service systemd-networkd

