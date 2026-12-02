#!/bin/bash
exec >/var/log/lab-setup.log 2>&1
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq && apt-get install -y -qq nfs-kernel-server nfs-common lsof psmisc >/dev/null
cat > /etc/systemd/system/mystery.service <<'EOF'
[Unit]
Description=totally normal service
[Service]
ExecStart=/bin/bash -c 'while true; do date >> /var/log/mystery.log; sleep 1; done'
Restart=always
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload && systemctl enable --now mystery
mkdir -p /srv/nfs /mnt/nfs && echo data > /srv/nfs/input.txt
echo "/srv/nfs 127.0.0.1(rw,sync,no_root_squash,no_subtree_check)" > /etc/exports
systemctl enable --now nfs-kernel-server && exportfs -ra
echo "localhost:/srv/nfsx /mnt/nfs nfs defaults 0 0" >> /etc/fstab
touch /tmp/lab-ready
