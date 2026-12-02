# From 3 nodes to 5

In `/root/tf-lab2`, write a `variable "node_count"` (default 3), a `local_file.node` with `count` that writes `nodes/node01.txt`, `nodes/node02.txt`… and an `output "nodes"`. Apply, then apply with `-var node_count=5` (read the plan first: +2, nothing destroyed).

> Click **Check** when you're done. If it fails, read the hint, fix it and check again. Stuck? The answer key is in your Obsidian track note.
