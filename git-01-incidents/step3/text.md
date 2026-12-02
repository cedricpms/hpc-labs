# Which commit broke the CPU count?

In `/root/bisect-lab`, `sh cpus.sh` should print 8 but prints 7. Find the first bad commit with `git bisect run`, then undo it with `git revert` (not reset).

> Click **Check** when you're done. If it fails, read the hint, fix it and check again. Stuck? The answer key is in your Obsidian track note.
