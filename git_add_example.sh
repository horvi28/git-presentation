#!/bin/bash

## Create a simple git repo for the demo
if [ -d "git_add_example" ]; then
    echo -e "\033[1;33m[WARNING]\033[0m Directory 'git_add_example' already exists. Deleting it..."
    rm -rf git_add_example
fi
mkdir git_add_example
cd git_add_example || exit 1

git init -b main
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

## Change file1.txt at several places, so there are more hunks for git add --patch
echo -e "\n\033[1;34m[INFO]\033[0m Change some lines in file1.txt without committing them"

for ((i = 1; i <= 20; i += 1)); do
    case $i in
        2) echo "line2 fixed a typo" ;;
        10) echo "line10 changed" ;;
        12) echo "line12 changed too" ;;
        *) echo "line$i" ;;
    esac
done > file1.txt
echo "line21 added at the end" >> file1.txt

# Create some new text file
touch file3.rst
touch file4.rst

# Create some markdown files as well
touch dir1/file2.md
touch dir1/file3.md

# Create an empty directory
mkdir dir2/

## Final words
echo -e "\n\033[1;34m[INFO]\033[0m Repository is ready for the git add demo!"
echo -e "You can find it in the \033[1;32mgit_add_example\033[0m folder: \033[1;32mcd git_add_example\033[0m"
echo -e "Check the state of the repository with \033[1;32mgit status\033[0m and the changes with \033[1;32mgit diff\033[0m"
echo -e "\tfile1.txt is changed at three places, the new files are untracked, and dir2 is not shown at all, because Git doesn't track empty directories."
echo -e "Stage only some of the changes in file1.txt: \033[1;32mgit add --patch\033[0m"
echo -e "Then compare \033[1;32mgit diff --staged\033[0m (staged) with \033[1;32mgit diff\033[0m (not staged yet)."
echo -e "Add only the Markdown files, also from the subdirectories: \033[1;32mgit add '*.md'\033[0m\n"