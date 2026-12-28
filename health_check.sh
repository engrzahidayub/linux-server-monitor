
#!/bin/bash

set -Eeuo pipefail

REPORT_DIR="reports"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/health-$(date +%Y%m%d-%H%M%S).txt"

OS_NAME=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2- | tr -d '"')
HOST=$(hostname)
KERNEL=$(uname -r)
UPTIME=$(uptime -p)

MEMORY_USAGE=$(free | awk '/Mem:/ {
    printf "%.0f", ($3/$2)*100
}')

DISK_USAGE=$(df -P / | awk 'NR==2 {
    gsub("%", "", $5)
    print $5
}')

{
    echo "=================================="
    echo "       LINUX SERVER HEALTH"
    echo "=================================="

    echo "Date: $(date)"
    echo "Hostname: $HOST"
    echo "Operating System: $OS_NAME"
    echo "Kernel: $KERNEL"
    echo "Uptime: $UPTIME"

    echo "----------------------------------"
    echo "Memory Usage: ${MEMORY_USAGE}%"
    echo "Disk Usage: ${DISK_USAGE}%"
    echo "----------------------------------"

    if (( MEMORY_USAGE >= 80 )); then
        echo "Memory Status: WARNING"
    else
        echo "Memory Status: HEALTHY"
    fi

    if (( DISK_USAGE >= 80 )); then
        echo "Disk Status: WARNING"
    else
        echo "Disk Status: HEALTHY"
    fi

    echo "=================================="
    echo "Report generated successfully."
} | tee "$REPORT_FILE"

echo "Report saved to: $REPORT_FILE"



