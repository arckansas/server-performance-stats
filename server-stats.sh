#!/usr/bin/env bash

# This script is intended to run on Linux (project requirement).
# macOS has different top/ps and doesn't include free.
if [[ "$(uname -s)" != "Linux" ]]; then
  echo "This script is intended to run on Linux (project requirement)."
  echo "You are on: $(uname -s)"
  echo
  echo "On macOS, test it via Docker:"
  echo '  docker run --rm -it -v "$PWD":/work -w /work ubuntu:24.04 bash'
  echo "  apt update && apt install -y procps"
  echo "  chmod +x server-stats.sh && ./server-stats.sh"
  exit 1
fi

echo "===== Server Performance Stats ====="
echo

# 1) Total CPU usage
# CPU usage = 100 - idle (idle берём из top)
cpu_usage=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i ~ /id/) {gsub(/[^0-9.]/,"",$i); print 100-$i}}')
echo "CPU Usage: ${cpu_usage}%"
echo

# 2) Total memory usage (Free vs Used + %)
# total = всего, available = условно "свободно", used = total - available
total_mem=$(free -m | awk '/Mem:/ {print $2}')
avail_mem=$(free -m | awk '/Mem:/ {print $7}')
used_mem=$((total_mem - avail_mem))

used_pct=$(awk -v u="$used_mem" -v t="$total_mem" 'BEGIN{printf "%.1f", (u/t)*100}')
free_pct=$(awk -v f="$avail_mem" -v t="$total_mem" 'BEGIN{printf "%.1f", (f/t)*100}')

echo "Memory (MB): Used ${used_mem} (${used_pct}%) | Free ${avail_mem} (${free_pct}%) | Total ${total_mem}"
echo

# 3) Total disk usage (по /)
disk_line=$(df -h / | awk 'NR==2 {print}')
disk_used=$(echo "$disk_line" | awk '{print $3}')
disk_avail=$(echo "$disk_line" | awk '{print $4}')
disk_total=$(echo "$disk_line" | awk '{print $2}')
disk_pct=$(echo "$disk_line" | awk '{print $5}')

echo "Disk (/): Used ${disk_used} | Free ${disk_avail} | Total ${disk_total} | Used% ${disk_pct}"
echo

# 4) Top 5 processes by CPU usage
echo "Top 5 processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo

# 5) Top 5 processes by memory usage
echo "Top 5 processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo
