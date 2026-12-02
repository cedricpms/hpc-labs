# The share vanished after reboot

`/mnt/nfs` should show `input.txt` from the NFS export `localhost:/srv/nfs`. Fix the line in `/etc/fstab` so `mount -a` works, waits for the network (`_netdev`) and can't hang boot (`nofail`).

> Click **Check** when you're done. If it fails, read the hint, fix it and check again. Stuck? The answer key is in your Obsidian track note.
