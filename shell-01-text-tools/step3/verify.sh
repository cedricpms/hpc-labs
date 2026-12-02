#!/bin/bash
/root/nodecheck.sh localhost >/dev/null && ! /root/nodecheck.sh localhost 10.255.255.1 >/dev/null && /root/nodecheck.sh localhost 10.255.255.1 | grep -q "10.255.255.1 DOWN" && shellcheck /root/nodecheck.sh
