#!/bin/bash
docker run --rm hpc-node:dev cat /etc/image-release | grep -q built-by-packer
