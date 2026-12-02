#!/bin/bash
exec >/var/log/lab-setup.log 2>&1
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq && apt-get install -y -qq git git-filter-repo >/dev/null
git config --global user.email lab@example.com; git config --global user.name "Lab"; git config --global init.defaultBranch main
mkdir -p /root/merge-lab && cd /root/merge-lab && git init -q
echo "PartitionName=debug Nodes=ALL MaxTime=30 State=UP" > slurm.conf && git add . && git commit -qm "base"
git switch -qc raise-maxtime && sed -i 's/MaxTime=30/MaxTime=60/' slurm.conf && git commit -qam "you: 60 min"
git switch -q main && sed -i 's/MaxTime=30/MaxTime=120/' slurm.conf && git commit -qam "kyle: 120 min"
mkdir -p /root/leak-lab && cd /root/leak-lab && git init -q
echo cfg > slurm.conf && head -c 64 /dev/urandom | base64 > munge.key && git add . && git commit -qm "initial"
for i in 1 2 3; do echo "# edit $i" >> slurm.conf; git commit -qam "edit $i"; done
mkdir -p /root/bisect-lab && cd /root/bisect-lab && git init -q
for i in $(seq 1 30); do if [ $i -lt 17 ]; then echo 'echo 8'; else echo 'echo 7'; fi > cpus.sh
  echo "# change $i" > "notes-$i.txt"; git add . && git commit -qm "change $i"; done
touch /tmp/lab-ready
