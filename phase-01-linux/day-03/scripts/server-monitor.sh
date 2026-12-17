#!/bin/bash

echo "===== Server Monitoring ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"

echo "===== Memory ====="
free -h

echo "===== Disk ====="
df -h /

echo "===== Uptime ====="
uptime

echo "============================="
