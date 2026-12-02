#!/bin/bash
grep -q old.dat /root/purge.txt && ! grep -q big.dat /root/purge.txt && [ -f /root/scratch/bob/big.dat ] && [ -f /root/scratch/carol/old.dat ]
