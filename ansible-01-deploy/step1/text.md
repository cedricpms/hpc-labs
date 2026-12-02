# Talk to your hosts

Write `/root/inventory.ini` with a group `[compute]` containing `localhost ansible_connection=local`. Ping the group and show its CPU facts (`-m setup -a filter=ansible_processor_vcpus`).

> Click **Check** when you're done. If it fails, read the hint, fix it and check again. Stuck? The answer key is in your Obsidian track note.
