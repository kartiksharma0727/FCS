#!/bin/bash
# Practical 1: Linux setup, GCC, compilation, timestamps and Makefiles

# A. Ubuntu and GCC setup
gcc --version
sudo apt update
sudo apt install build-essential

# B. Compile and run a small C program
gcc -Wall -Wextra hello.c -o hello
./hello
gcc -E hello.c -o hello.i
gcc -S hello.i -o hello.s
head -n 8 hello.s

# C. Check and update timestamps
stat hello.c
touch -a hello.c
touch -m hello.c
stat hello.c

# D. Build a calculator from separate source files
make
./test.exe
make clean
