# Version the image

Add a shell step that writes the `git_sha` variable to `/etc/hpc-image.txt`, then build with `-var git_sha=$(date +%s)`.

> Click **Check** when you're done. If it fails, read the hint, fix it and check again. Stuck? The answer key is in your Obsidian track note.
