#!/bin/bash
echo "[+] Crontab"
crontab -l 2>/dev/null

echo
echo "[+] Systemd Services"
systemctl list-unit-files --type=service | grep enabled
