#!/bin/bash
# Practical 7: Local Git repository, commits and history

# Create and stage a local project
git --version
mkdir ~/git_demo
cd ~/git_demo
git init
git branch -M main
git config user.name "Kartik Sharma"
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status
git add .
git status

# Commit the files, make a change and review it
git commit -m "Initial commit: Add README.md and app.js"
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"
git log --oneline
git status
