#!/bin/bash
cd /root/bisect-lab && [ "$(sh cpus.sh)" = 8 ] && git log --oneline -1 | grep -qi revert && ! git bisect log >/dev/null 2>&1
