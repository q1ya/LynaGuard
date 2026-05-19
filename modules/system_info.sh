#!/bin/bash
echo "[+] Hostname"
hostname

echo
echo "[+] Kernel"
uname -a

echo
echo "[+] Disk Usage"
df -h

echo
echo "[+] Memory Usage"
free -m
