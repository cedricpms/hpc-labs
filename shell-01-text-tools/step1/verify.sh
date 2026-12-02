#!/bin/bash
cd /root/lab00 && [ -s failed.txt ] && [ "$(wc -l < failed.txt)" = "$(grep -c FAILED jobs.log)" ] && ! grep -q "[a-z=]" failed.txt
