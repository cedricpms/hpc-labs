#!/bin/bash
umount /mnt/nfs 2>/dev/null; mount -a && findmnt /mnt/nfs >/dev/null && ls /mnt/nfs | grep -q input.txt && grep /mnt/nfs /etc/fstab | grep -q _netdev && grep /mnt/nfs /etc/fstab | grep -q nofail
