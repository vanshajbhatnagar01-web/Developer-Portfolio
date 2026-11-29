
#!/bin/bash

# Author: Vanshaj Bhatnagar
# Purpose: Generate a system information report

echo "===================================="
echo "     SYSTEM INFORMATION REPORT"
echo "===================================="

echo "Name: Vanshaj Bhatnagar"
echo "Roll Number: 2601010032"
echo "Date: $(date)"
echo

echo "----- CPU INFORMATION -----"
cpu_model=$(lscpu | grep "Model name" | head -1 | cut -d ':' -f 2)
cpu_cores=$(lscpu | awk -F: '/Core\(s\) per socket/ {gsub(/ /, "", $2); print $2}')

echo "CPU Model: $cpu_model"
echo "Number of Cores: $cpu_cores"
echo

echo "----- MEMORY INFORMATION -----"
total_memory=$(free -h | awk '/Mem:/ {print $2}')
used_memory=$(free -h | awk '/Mem:/ {print $3}')

echo "Total Memory: $total_memory"
echo "Used Memory: $used_memory"
echo

echo "----- TOP 3 CPU PROCESSES -----"
ps aux --sort=-%cpu | head -4
echo

echo "Report generated successfully!"
echo "===================================="

