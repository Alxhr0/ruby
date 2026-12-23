#!/usr/bin/env nu

source ../assets/live.nu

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

x bind-var home /var/home "0755"
x bind-var root /var/roothome "0700"
x bind-var mnt /var/mnt "0755"

r#'d /var/lib/libvirt          0755 root root -
d /var/lib/libvirt/secrets  0700 root root -
'# | x ^install -Dm644 /dev/stdin /usr/lib/tmpfiles.d/libvirt-secrets.conf

x ^rm -rf /boot /usr/local /srv /var /usr/lib/sysimage/log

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
'# | x ^install -Dm644 /dev/stdin /usr/lib/systemd/system/snap.mount

x ^systemctl enable snap.mount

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
" | save -f /etc/chrony.conf

"d /var/lib/chrony 0750 chrony chrony\n" | save --append /usr/lib/tmpfiles.d/chrony.conf

"[Match]\nType=ether\n\n[Network]\nDHCP=yes\n" | save -f /usr/lib/systemd/network/20-wired.network
