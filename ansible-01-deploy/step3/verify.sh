#!/bin/bash
cd /root/deploy && ansible-playbook site.yml 2>/dev/null | grep -q "changed=0"
