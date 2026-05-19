#!/bin/bash
WEB_DIRS="/var/www /usr/share/nginx/html /www/wwwroot"

KEYWORDS="eval\(|base64_decode|assert\(|system\(|shell_exec|passthru|exec\("

for dir in $WEB_DIRS
do
    if [ -d "$dir" ]; then
        echo "[+] Scanning $dir"
        grep -RniE "$KEYWORDS" "$dir" 2>/dev/null | head -50
    fi
done
