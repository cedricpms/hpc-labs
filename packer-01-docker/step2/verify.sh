#!/bin/bash
v=$(docker run --rm hpc-node:dev cat /etc/hpc-image.txt 2>/dev/null) && [ -n "$v" ] && [ "$v" != unknown ]
