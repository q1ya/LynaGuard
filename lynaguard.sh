#!/bin/bash

RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[36m"
RESET="\033[0m"

BASE_DIR=$(cd "$(dirname "$0")" && pwd)
REPORT_DIR="$BASE_DIR/reports"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
REPORT_FILE="$REPORT_DIR/report_$TIMESTAMP.txt"

mkdir -p "$REPORT_DIR"

banner() {
clear
printf "${BLUE}"
cat << 'EOF'
██╗  ██╗██╗   ██╗███╗   ██╗ █████╗  ██████╗ ██╗   ██╗ █████╗ ██████╗ ██████╗
██║  ██║╚██╗ ██╔╝████╗  ██║██╔══██╗██╔════╝ ██║   ██║██╔══██╗██╔══██╗██╔══██╗
███████║ ╚████╔╝ ██╔██╗ ██║███████║██║  ███╗██║   ██║███████║██████╔╝██║  ██║
██╔══██║  ╚██╔╝  ██║╚██╗██║██╔══██║██║   ██║██║   ██║██╔══██║██╔══██╗██║  ██║
██║  ██║   ██║   ██║ ╚████║██║  ██║╚██████╔╝╚██████╔╝██║  ██║██║  ██║██████╔╝
╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═══╝╚═╝  ╚═╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝
EOF
printf "${RESET}\n"
}

log_section() {
    echo "====================================================" | tee -a "$REPORT_FILE"
    echo "[$(date)] $1" | tee -a "$REPORT_FILE"
    echo "====================================================" | tee -a "$REPORT_FILE"
}

run_module() {
    local module=$1
    local name=$2

    log_section "$name"

    if [ -f "$BASE_DIR/modules/$module" ]; then
        bash "$BASE_DIR/modules/$module" | tee -a "$REPORT_FILE"
    else
        echo "[!] Module missing: $module" | tee -a "$REPORT_FILE"
    fi
}

banner

echo -e "${GREEN}[+] Report File:${RESET} $REPORT_FILE"

run_module system_info.sh "System Information"
run_module user_audit.sh "User Audit"
run_module network_audit.sh "Network Audit"
run_module process_audit.sh "Process Audit"
run_module persistence_audit.sh "Persistence Audit"
run_module webshell_scan.sh "WebShell Scan"
run_module miner_scan.sh "Miner Scan"
run_module log_audit.sh "Log Audit"

echo -e "${GREEN}[✓] Scan Complete${RESET}"
echo -e "${YELLOW}[+] Report:${RESET} $REPORT_FILE"
