#!/bin/bash

DATE=$(date '+%Y-%m-%d %H:%M:%S')
THRESHOLD=80

USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')

if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "$DATE : WARNING - Disk usage is ${USAGE}%" >> ../logs/disk_alert.log
else
    echo "$DATE : OK - Disk usage is ${USAGE}%" >> ../logs/disk_alert.log
fi

