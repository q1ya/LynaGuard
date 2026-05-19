#!/bin/bash
echo "[+] Top CPU Processes"
ps aux --sort=-%cpu | head

echo
echo "[+] Suspicious Process Keywords"
ps aux | egrep 'xmrig|kinsing|miner|bash -i|nc |socat|python -c'
