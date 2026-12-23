#!/usr/bin/env bash

source /tmp/scripts/assets/live.nu


x systemctl enable NetworkManager snapd snapd.apparmor setup-nix

x systemctl disable getty@.service
x systemctl enable kmsconvt@.service

x systemctl disable sshd

x systemctl mask libvirtd-tls.socket libvirtd-tcp.socket
x systemctl mask systemd-firstboot.service systemd-networkd
