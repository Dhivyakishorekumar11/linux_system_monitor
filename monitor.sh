#!/bin/bash

# Linux System Monitor 

DATE=$(date '+%Y-%m-%d %H:%M:%S')
LOG_FILE="system.log"

echo "====== Dhivya System Monitor ======" | tee -a $LOG_FILE
echo "$DATE" | tee -a $LOG_FILE

# Disk Usage
DISK=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "Disk Usage: $DISK%" | tee -a $LOG_FILE
if [ $DISK -ge 80 ]; then
  echo "⚠️ Disk usage above threshold!" | tee -a $LOG_FILE
else
  echo "✅ Disk usage is under control" | tee -a $LOG_FILE
fi

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
echo "CPU Usage: $CPU%" | tee -a $LOG_FILE
if [ $CPU -ge 80 ]; then
  echo "⚠️ CPU usage above threshold!" | tee -a $LOG_FILE
else
  echo "✅ CPU usage is under control" | tee -a $LOG_FILE
fi

# Memory Usage
MEM=$(free | grep Mem | awk '{print int($3/$2 * 100.0)}')
echo "Memory Usage: $MEM%" | tee -a $LOG_FILE
if [ $MEM -ge 80 ]; then
  echo "⚠️ Memory usage above threshold!" | tee -a $LOG_FILE
else
  echo "✅ Memory usage is under control" | tee -a $LOG_FILE
fi

echo "----------------------------------" | tee -a $LOG_FILE
