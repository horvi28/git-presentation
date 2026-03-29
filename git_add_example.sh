#!/bin/bash

## Create a simple git repo for the demo
if [ -d "git_add_example" ]; then
    echo -e "\033[1;33m[WARNING]\033[0m Directory 'git_add_example' already exists. Deleting it..."
    rm -rf git_add_example
fi
mkdir git_add_example
cd git_add_example #|| exit 1

git init
echo ""

## Create initial files
echo -e "\n\033[1;34m[INFO]\033[0m Creating some commits..."

touch file1.txt
touch file2.txt
mkdir dir1
touch dir1/file1.md
git add .
git commit -m "Initial files and folders"

## Create a new file with some content
echo -e "\n\033[1;34m[INFO]\033[0m Fill file1.txt with content"

for ((i = 1; i <= 20; i += 1)); do echo "line$i" >> file1.txt; done

git add file1.txt
git commit -m "Add content to file1.txt"

# Create some new text file
touch file3.rst
touch file4.rst

# Create some markdown files as well
touch dir1/file2.md
touch dir1/file3.md

# Create an empty directory
mkdir dir2/

echo -e "\n\033[1;34m[INFO]\033[0m Repository is ready for git add demo!"