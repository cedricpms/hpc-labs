#!/bin/bash
[ "$(tr -d " \n" < /root/answer.txt)" = 3 ] && ! grep -q "exit 3" /root/packer-lab/node.pkr.hcl && docker image inspect hpc-node:dev >/dev/null
