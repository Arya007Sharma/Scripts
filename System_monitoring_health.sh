#!/bin/bash

LOG_FILE="/var/log/system_health.log"

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

while true; do
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
    MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
    DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

    ALERT=""

    if (( ${CPU_USAGE%.*} > CPU_THRESHOLD )); then
        ALERT+="ALERT: High CPU usage detected: ${CPU_USAGE}% at $TIMESTAMP\n"
    fi

    if (( ${MEM_USAGE%.*} > MEM_THRESHOLD )); then
        ALERT+="ALERT: High Memory usage detected: ${MEM_USAGE}% at $TIMESTAMP\n"
    fi

    if (( DISK_USAGE > DISK_THRESHOLD )); then
        ALERT+="ALERT: High Disk usage detected: ${DISK_USAGE}% at $TIMESTAMP\n"
    fi

    if [ -n "$ALERT" ]; then
        echo -e "$ALERT" | tee -a "$LOG_FILE"
    else
        echo "$TIMESTAMP: System health is normal." >> "$LOG_FILE"
    fi

    sleep 60
done

