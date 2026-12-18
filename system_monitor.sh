#!/bin/bash
set -u

disc_threshold=80
mem_threshold=80
log_file=/tmp/monitor.log

log_msg() {
        echo "[$(date '+%F %T')] $1" | tee -a "$log_file"
}

# --- 1. Disk ---
disc_usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$disc_usage" -gt "$disc_threshold" ]; then
        log_msg "WARNING: Disc usage is ${disc_usage}% (limit ${disc_threshold}%)"
else
        log_msg "OK: Disc usage is ${disc_usage}%"
fi

# --- 2. Memory ---
mem_usage=$(memory_pressure | awk '/free percentage/ {gsub("%","",$5); print 100-$5}')
if [ "$mem_usage" -gt "$mem_threshold" ]; then
        log_msg "WARNING: Memory usage is ${mem_usage}% (limit ${mem_threshold}%)"
else
        log_msg "OK: Memory usage is ${mem_usage}%"
fi

# --- 3. Top processes ---
echo "Top 5 processes by CPU:"
ps -Ao pid,user,%cpu,%mem,comm -r | head -n 6

echo "Top 5 processes by Memory:"
ps -Ao pid,user,%cpu,%mem,comm -m | head -n 6
