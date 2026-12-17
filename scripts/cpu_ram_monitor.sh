#!/bin/bash

DATE=$(date '+%Y-%m-%d %H:%M:%S')

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
RAM=$(free | awk '/Mem/ {printf("%.0f"), $3/$2 * 100}')

CPU_THRESHOLD=80
RAM_THRESHOLD=75

if [ "${CPU%.*}" -ge "$CPU_THRESHOLD" ]; then
    echo "$DATE : WARNING - High CPU Usage = ${CPU}%" >> ../logs/alerts.log
else
    echo "$DATE : CPU OK = ${CPU}%" >> ../logs/alerts.log
fi

if [ "$RAM" -ge "$RAM_THRESHOLD" ]; then
    echo "$DATE : WARNING - High RAM Usage = ${RAM}%" >> ../logs/alerts.log
else
    echo "$DATE : RAM OK = ${RAM}%" >> ../logs/alerts.log
fi
