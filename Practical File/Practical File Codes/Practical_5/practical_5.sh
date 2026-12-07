#!/bin/bash
# Practical 5: Process creation, execution and synchronization

gcc -Wall -Wextra fork_demo.c -o fork_demo
./fork_demo
gcc -Wall -Wextra exec_demo.c -o exec_demo
./exec_demo
gcc -Wall -Wextra wait_demo.c -o wait_demo
./wait_demo
ps -ef | head -n 9
