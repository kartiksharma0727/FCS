#!/bin/bash
# Practical 3: Directory navigation and directory commands

# Create a directory tree and set its permissions
pwd
mkdir -pm 755 app/build/logs/2026
ls -ld app app/build/logs/2026

# Follow a symbolic link
ln -s /var/www/html link_dir
cd link_dir
pwd -L
pwd -P
cd -

# Create and remove empty directories
mkdir -pv grandparent/parent/nested
rmdir -pv grandparent/parent/nested
rm link_dir
rmdir -p app/build/logs/2026
