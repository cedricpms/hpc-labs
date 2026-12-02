#!/bin/bash
echo "Setting up your lab environment (1-3 minutes)..."
while [ ! -f /tmp/lab-ready ]; do sleep 3; echo -n "."; done
echo; echo "Ready! Start with the first step."
