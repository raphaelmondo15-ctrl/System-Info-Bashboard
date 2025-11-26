#! /bin/bash

Host_name=$(hostname)
Current_username=$(whoami)
Date=$(date)
# up_time=$(uptime -p)


echo "============================="
echo "   SYSTEM Identity  "
echo "============================="
echo ""
echo "Computer Name: $Host_name"
echo "Current Username: $Current_username"
echo "Date: $Date"

echo ""
echo "=============================="
echo "         UPTIME               "
echo "=============================="

echo "uptime: $(uptime | sed 's/. *up //; s/ , [0-9]* users. *//')"

echo "=============================="
echo "     MEMORY USAGE             "
echo "=============================="

MEN_TOTAL=$(sysctl -n hw.memsize)
MEN_TOTAL=$((MEN_TOTAL / 1024 / 1024))
MEN_FREE=$(vm_stat | awk '/free/ {print $8}')
PAGE_SIZE=$(vm_stat | head -n 1 | awk '{print $8}')
MEN_FREE=$((MEN_FREE * PAGE_SIZE / 1024 / 1024))
MEN_USED=$((MEN_TOTAL - MEN_FREE))

echo "TOTAL: $MEN_TOTAL"
echo "Used: $MEN_USED"
echo "Free: $MEN_FREE"

echo "==================="
echo "     Disk Usage    "
echo "==================="

disk_total=$(df -h / | awk 'NR==2 {print $2}')
disk_used=$(df -h / | awk 'NR==2 {print $3}' )
disk_free=$(df -h / | awk 'NR==2 {print $4}')

echo "Total disk space: $disk_total"
echo "Used disk space: $disk_used"
echo "free disk space: $disk_free"

echo "=============================="
echo "     Running Processes        "
echo "=============================="

TOTAL_PROCS=$(ps aux | wc -l)
echo "Total running processes: $TOTAL_PROCS"
echo "Top 5 memory cunsuming running processe"
ps aux | sort -nrk 4 | head -n 6