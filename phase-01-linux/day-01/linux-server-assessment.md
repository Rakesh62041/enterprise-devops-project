# Day 1 - Linux Server Assessment

## Environment
- Cloud: AWS
- OS: Amazon Linux 2023
- Server: EC2

## System Assessment
- cat /etc/os-release
- uname -a
- hostnamectl
- lscpu
- nproc
- free -h
- df -hT
- lsblk

## Process Management
- top
- ps aux
- ps aux --sort=-%cpu | head -10
- ps aux --sort=-%mem | head -10
- uptime

## Network Inspection
- ip addr
- ip route
- ss -tulpn

## Log Troubleshooting
- journalctl -n 50 --no-pager
- journalctl -u sshd -n 30 --no-pager
- journalctl -p 3 -xb --no-pager
- dmesg -T | tail -30
- journalctl --disk-usage
- journalctl --list-boots

## Learning Outcome
Practiced Linux server health assessment,
resource monitoring, process management,
network inspection and log troubleshooting.
