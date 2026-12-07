#!/bin/bash
# Practical 6: Linux memory monitoring, malloc and sbrk

# A. Read system memory and process values
free -h
vmstat 1 3
ps -p $$ -o pid,ppid,rss,vsz,cmd

# B. Observe the program break with sbrk
gcc -Wall -Wextra sbrk_demo.c -o sbrk_demo
./sbrk_demo

# C. Compare a small and a large malloc request
gcc -Wall -Wextra malloc_threshold.c -o malloc_threshold
./malloc_threshold

# D. Observe demand paging
gcc -Wall -Wextra demand_paging.c -o demand_paging
./demand_paging
# In a second terminal while demand_paging is waiting (replace <PID>):
# ps -p <PID> -o pid,vsz,rss,cmd
# pmap <PID>
# cat /proc/<PID>/status
