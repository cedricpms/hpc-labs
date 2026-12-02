# A step fails

Add a provisioner with `inline = ["exit 3"]`, build with `PACKER_LOG=1 packer build -on-error=abort .` and find which step failed and its exit code. Write just the exit code to `/root/answer.txt`, then remove the bad step and build again.

> Click **Check** when you're done. If it fails, read the hint, fix it and check again. Stuck? The answer key is in your Obsidian track note.
