#!/bin/bash
# Practical 8: Linux file management, viewing and help

# Create and manage practice files
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
pwd
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt && mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

# View file contents and command help
cat -n notes/day1.txt notes/day2_archived.txt
head -n 3 /etc/passwd
tail -n 2 /etc/passwd
whatis cp ls
man -k "directory" | head -n 3

# Remove only the practice files
cd ~
rm -i ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
rmdir ~/cli_lab/data
rm -ri ~/cli_lab
