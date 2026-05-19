#!/bin/bash
KEYWORDS="xmrig|minerd|kinsing|kdevtmpfsi"

echo "[+] Miner Files"
find / -type f 2>/dev/null | egrep "$KEYWORDS" | head -50
