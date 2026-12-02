#!/bin/bash
cd /root/leak-lab && [ -z "$(git log --all --oneline -- munge.key)" ] && grep -q munge.key .gitignore && [ "$(git rev-list --count HEAD)" -ge 4 ]
