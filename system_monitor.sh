#!/bin/bash
set -u
disc_threshold=80
disc_usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$disc_usage" -gt "$disc_threshold" ];  then
	echo "Warning: Disc usage is ${disc_usage}% (limit ${disc_threshold}%)"
else
	echo "OK: Disk usage is ${disc_usage}%"
fi
