#!/usr/bin/env nu

source ../assets/live.nu
source ../assets/package.nu

#"HOME=/var/home\n" | save --append /etc/default/useradd

def bind-var [name: string, src: string, mode: string] {
    let target = $"/($name)"

    if ($target | path type) == "symlink" {
        x ^rm $target
    }
    x ^mkdir -p $target
    x ^chmod $mode $target
    $"d ($src) ($mode) root root -\n" | save -f $"/usr/lib/tmpfiles.d/var-($name).conf"

    $"[Unit]
Description=Bind ($src) to /($name)

[Mount]
What=($src)
Where=/($name)
Type=none
Options=bind,x-mount.mkdir

[Install]
WantedBy=local-fs.target
" | save -f $"/usr/lib/systemd/system/($name).mount"

    x ^systemctl enable $"($name).mount"
}

bind-var home /var/home "0755"
bind-var root /var/roothome "0700"
bind-var mnt /var/mnt "0755"

r#'d /var/lib/libvirt          0755 root root -
d /var/lib/libvirt/secrets  0700 root root -
'# | save -f  /usr/lib/tmpfiles.d/libvirt-secrets.conf

# Remove unneeded packages and keep the dpkg database with the image instead of in /var
pkgarm

if ("/var/lib/dpkg" | path type) == "dir" {
    ^mkdir -p /usr/lib/sysimage
    ^mv /var/lib/dpkg /usr/lib/sysimage/dpkg
}

"L+ /var/lib/dpkg - - - - /usr/lib/sysimage/dpkg\n"
| save -f /usr/lib/tmpfiles.d/dpkg.conf


x ^rm -rf /boot /usr/local /srv /usr/lib/sysimage/log

x ^rm -rf /snap
x ^mkdir /snap

r#'[Unit]
Description=Bind mount for snapd's /snap directory
RequiresMountsFor=/var/lib/snapd/snap
Before=snapd.service snapd.socket

[Mount]
What=/var/lib/snapd/snap
Where=/snap
Type=none
Options=bind

[Install]
WantedBy=local-fs.target
'# | save -f /usr/lib/systemd/system/snap.mount

x ^systemctl enable snap.mount

^find /var -mindepth 1 -maxdepth 1 -type d '!' -name cache -exec rm -rf '{}' +
^find /var/cache -mindepth 1 -maxdepth 1 -type d -exec rm -rf '{}' +

x ^mkdir -p /sysroot /boot /usr/lib/ostree /var /nix

x ^ln -sT sysroot/ostree /ostree
x ^ln -sT var/srv /srv
x ^ln -sT ../var/usrlocal /usr/local

[opt srv usrlocal]
| each {|dir| $"d /var/($dir) 0755 root root -\n" }
| str join
| save --append /usr/lib/tmpfiles.d/bootc-base-dirs.conf

"L /var/lock - - - - ../run/lock\n" | save -f /usr/lib/tmpfiles.d/var-lock.conf

"d /run/media 0755 root root -\n" | save --append /usr/lib/tmpfiles.d/bootc-base-dirs.conf

"[composefs]\nenabled = yes\n[sysroot]\nreadonly = true\n" | save -f /usr/lib/ostree/prepare-root.conf

"uninitialized\n" | save -f /etc/machine-id

"# NTP pool — four servers for reliability
pool pool.ntp.org iburst

driftfile /var/lib/chrony/drift
makestep 1.0 3
rtcsync
ntsdumpdir /var/lib/chrony
logdir /var/log/chrony
" | save -f /etc/chrony/chrony.conf

"d /var/lib/chrony 0750 _chrony _chrony -\nd /var/log/chrony 0750 _chrony _chrony -\n"
| save -f /usr/lib/tmpfiles.d/chrony.conf

"[Match]\nType=ether\n\n[Network]\nDHCP=yes\n" | save -f /usr/lib/systemd/network/20-wired.network
