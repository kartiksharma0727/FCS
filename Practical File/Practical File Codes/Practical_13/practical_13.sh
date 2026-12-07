#!/bin/bash
# Practical 13: Linux system performance monitoring

# Run the commands one at a time
top
htop
vmstat 2
iostat
free -h

# If htop or iostat is missing (with instructor permission):
sudo apt update
sudo apt install htop sysstat
