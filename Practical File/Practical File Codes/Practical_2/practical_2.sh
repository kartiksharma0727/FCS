#!/bin/bash
# Practical 2: Linux navigation, file operations and command help

# Navigation and workspace
pwd
ls -la ~
mkdir -p ~/linux_lab/docs
cd ~/linux_lab
cd docs
cd ..

# Create, copy, rename and view files
cd ~/linux_lab
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
cat -n primary.txt
less primary.txt

# Locate utilities and display command help
whereis ls
whereis -b gcc
whatis cat
whatis less
whatis cp mv rm
cat --help

# Clean up the practice folder
cd ~
rm -r -i ~/linux_lab
