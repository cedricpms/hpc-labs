#!/bin/bash
cd /root/tf-lab2 && [ "$(ls nodes | wc -l)" = 5 ] && terraform output -json nodes | grep -q 05
