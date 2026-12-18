A simple Bash script that checks disk and memory usage, warns when they cross a set limit, shows the top resource-consuming processes, and logs alerts to a file.


Features
Disk usage check: reads the root filesystem usage and prints a warning if it is above the threshold.
Memory usage check: calculates used memory % and prints a warning if it is above the threshold.
Top processes: lists the top 5 processes by CPU and the top 5 by memory.
Alerts and logging: every alert is printed with a timestamp and also saved to a log file.
