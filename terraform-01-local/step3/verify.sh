#!/bin/bash
cd /root/tf-lab3 && [ "$(head -1 /tmp/platform-status.txt)" = "HPC lab - Terraform OK" ] && terraform plan -input=false -detailed-exitcode >/dev/null
