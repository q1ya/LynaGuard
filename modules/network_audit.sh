#!/bin/bash
echo "[+] Listening Ports"
ss -tunlp

echo
echo "[+] Established Connections"
ss -antp | grep ESTAB
