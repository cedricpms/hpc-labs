#!/bin/bash
cd /root/merge-lab && ! grep -q "<<<<<<<\|>>>>>>>" slurm.conf && grep -q MaxTime=60 slurm.conf && git log --oneline -1 | grep -qi merge && [ -z "$(git status --porcelain)" ]
