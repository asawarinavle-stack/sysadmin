#!/bin/bash

LOGFILE="$HOME/day1/reports/server_health.log"

DATE=$(date "+%Y-%m-%d %H:%M:%S")

echo "=========================================" >> $LOGFILE
echo "SERVER HEALTH REPORT - $DATE" >> $LOGFILE
echo "=========================================" >> $LOGFILE

echo "" >> $LOGFILE
echo "DISK USAGE" >> $LOGFILE
df -h >> $LOGFILE

echo "" >> $LOGFILE
echo "MEMORY USAGE" >> $LOGFILE
free -h >> $LOGFILE

echo "" >> $LOGFILE
echo "CPU LOAD" >> $LOGFILE
uptime >> $LOGFILE

echo "" >> $LOGFILE
echo "ACTIVE SERVICES" >> $LOGFILE
systemctl list-units --type=service --state=running >> $LOGFILE

echo "" >> $LOGFILE
echo "TOP MEMORY PROCESSES" >> $LOGFILE
ps aux --sort=-%mem | head -6 >> $LOGFILE

echo "" >> $LOGFILE
echo "SYSTEM UPTIME" >> $LOGFILE
uptime -p >> $LOGFILE

echo "" >> $LOGFILE
echo "HEALTH CHECK COMPLETED" >> $LOGFILE
echo "" >> $LOGFILE
