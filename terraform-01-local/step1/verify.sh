#!/bin/bash
cd /root/tf-lab1 && grep -q node02 inventory.ini && terraform plan -input=false -detailed-exitcode >/dev/null
