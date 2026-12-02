#!/bin/bash
s1=$(stat -c %s /var/log/mystery.log); sleep 3; s2=$(stat -c %s /var/log/mystery.log); [ "$s1" = "$s2" ] && ! systemctl is-enabled mystery 2>/dev/null | grep -qx enabled
