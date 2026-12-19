#!/usr/bin/env bash

set -xeuo pipefail

#echo "HOME=/var/home" | tee -a "/etc/default/useradd"

bind_var() {
	local name=$1 source=$2 mode=$3

	if [[ -L /$name ]]; then
		rm "/$name"
	fi
	mkdir -p "/$name"
	chmod "$mode" "/$name"
	echo "d $source $mode root root -" >"/usr/lib/tmpfiles.d/var-$name.conf"

	cat >"/usr/lib/systemd/system/$name.mount" <<EOF
[Unit]
Description=Bind $source to /$name

[Mount]
What=$source
Where=/$name
Type=none
Options=bind,x-mount.mkdir

[Install]
WantedBy=local-fs.target
EOF

	systemctl enable "$name.mount"
}

bind_var home /var/home 0755
bind_var root /var/roothome 0700
bind_var mnt /var/mnt 0755

install -Dm644 /dev/stdin /usr/lib/tmpfiles.d/libvirt-secrets.conf <<'EOF'
d /var/lib/libvirt          0755 root root -
d /var/lib/libvirt/secrets  0700 root root -
EOF


rm -rf /boot /usr/local /srv /var /usr/lib/sysimage/log

rm -rf /snap
mkdir /snap

install -Dm644 /dev/stdin /usr/lib/systemd/system/snap.mount <<'EOF'
[Unit]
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
EOF

systemctl enable snap.mount

mkdir -p /sysroot /boot /usr/lib/ostree /var /nix

ln -sT sysroot/ostree /ostree && ln -sT var/srv /srv && ln -sT ../var/usrlocal /usr/local

echo "$(for dir in opt srv usrlocal; do echo "d /var/$dir 0755 root root -"; done)" | tee -a "/usr/lib/tmpfiles.d/bootc-base-dirs.conf"

cat > /usr/lib/tmpfiles.d/var-lock.conf <<'EOF'
L /var/lock - - - - ../run/lock
EOF

printf "d /run/media 0755 root root -" | tee -a "/usr/lib/tmpfiles.d/bootc-base-dirs.conf"

printf '[composefs]\nenabled = yes\n[sysroot]\nreadonly = true\n' | tee "/usr/lib/ostree/prepare-root.conf"

echo "uninitialized" >/etc/machine-id

printf '# NTP pool — four servers for reliability\npool pool.ntp.org iburst\n\ndriftfile /var/lib/chrony/drift\nmakestep 1.0 3\nrtcsync\nntsdumpdir /var/lib/chrony\nlogdir /var/log/chrony\n' \
	>/etc/chrony.conf

printf 'd /var/lib/chrony 0750 chrony chrony\n' \
	>>/usr/lib/tmpfiles.d/chrony.conf

printf '[Match]\nType=ether\n\n[Network]\nDHCP=yes\n' \
	>/usr/lib/systemd/network/20-wired.network
