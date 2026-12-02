#!/bin/bash
exec >/var/log/lab-setup.log 2>&1
set -x
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq && apt-get install -y -qq shellcheck iputils-ping >/dev/null
mkdir -p /root/lab00 && cd /root/lab00
for i in $(seq 1 500); do u=user$((RANDOM%5)); s=COMPLETED; [ $((RANDOM%10)) -eq 0 ] && s=FAILED
  echo "2026-12-0$((RANDOM%9+1)) job=$i user=$u state=$s"; done > jobs.log
mkdir -p /root/scratch/{alice,bob,carol}
fallocate -l 300M /root/scratch/bob/big.dat; fallocate -l 50M /root/scratch/alice/a.dat
fallocate -l 120M /root/scratch/carol/old.dat; touch -d '45 days ago' /root/scratch/carol/old.dat
touch /tmp/lab-ready
