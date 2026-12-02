#!/bin/bash
curl -s localhost:8888/status.html | grep -qx "HPC lab - Ansible OK"
