#!/bin/bash

# Absolute paths
LOG_FILE="/home/ravishankarjha/linux_monitoring_project/logs/system_monitor.log"

# Date
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Thresholds
DISK_THRESHOLD=80
CPU_THRESHOLD=80
RAM_THRESHOLD=75

# Get Disk Usage
DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

# Get CPU Usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

# Get RAM Usage
RAM_USAGE=$(free | awk '/Mem/ {printf("%.0f"), $3/$2 * 100}')

# Write log header
echo "-----------------------------" >> "$LOG_FILE"
echo "$DATE" >> "$LOG_FILE"

# Disk Check
if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    echo "WARNING: Disk Usage = ${DISK_USAGE}%" >> "$LOG_FILE"
else
    echo "Disk OK = ${DISK_USAGE}%" >> "$LOG_FILE"
fi

# CPU Check
CPU_INT=${CPU_USAGE%.*}
if [ "$CPU_INT" -ge "$CPU_THRESHOLD" ]; then
    echo "WARNING: CPU Usage = ${CPU_USAGE}%" >> "$LOG_FILE"
else
    echo "CPU OK = ${CPU_USAGE}%" >> "$LOG_FILE"
fi

# RAM Check
if [ "$RAM_USAGE" -ge "$RAM_THRESHOLD" ]; then
    echo "WARNING: RAM Usage = ${RAM_USAGE}%" >> "$LOG_FILE"
else
    echo "RAM OK = ${RAM_USAGE}%" >> "$LOG_FILE"
fi


