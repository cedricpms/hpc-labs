#!/bin/bash
ansible -i /root/inventory.ini compute -m ping >/dev/null
