#!/bin/bash
echo "[+] SSH Failed Login"
grep 'Failed password' /var/log/auth.log 2>/dev/null | tail -20

echo
echo "[+] Bash History"
find /home -name .bash_history -exec tail -20 {} \; 2>/dev/null
