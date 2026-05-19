#!/bin/bash
echo "[+] Current Logged Users"
who

echo
echo "[+] UID 0 Users"
awk -F: '$3 == 0 {print $1}' /etc/passwd

echo
echo "[+] SSH Authorized Keys"
find /home -name authorized_keys -exec ls -al {} \; 2>/dev/null
