#!/bin/bash

## Create a simple git repo for the demo
if [ -d "git_bisect_example" ]; then
    echo -e "\033[1;33m[WARNING]\033[0m Directory 'git_bisect_example' already exists. Deleting it..."
    rm -rf git_bisect_example
fi
mkdir git_bisect_example
cd git_bisect_example || exit 1

echo -e "\033[1;34m[INFO]\033[0m Creating example git repository...\n"
git init -b main
git config --local core.autocrlf input # For the line endings
echo -e "\n"

## Create some initial commit
echo -e "\033[1;34m[INFO]\033[0m Creating some commits...\n"
echo "This is a Readme file" > README.md
git add README.md
git commit -m "Add README file"
echo ""

## Create a health check file
# It will echo OK and return 0 by default
cat <<EOL > healthcheck.sh
#!/bin/bash

echo -e "\nHealthcheck: OK"
exit 0
EOL

# Make it executable, also in the repository (on Windows, chmod alone is not enough)
chmod +x healthcheck.sh

# Commit it
git add --chmod=+x healthcheck.sh
git commit -m "Initial working version of healthcheck.sh"
echo ""

# Add a tag for this version
git tag -a v1.0 -m "Version 1.0: Add healthcheck.sh"

## Make some other random commit
touch file1.txt
git add file1.txt
git commit -m "Add my favorite file1.txt"
echo ""

touch file2.txt
git add file2.txt
git commit -m "Add my other favorite file"
echo ""

## Introduce a BUG in healthcheck.sh
cat <<EOL > healthcheck.sh
#!/bin/bash

# Let's introduce a bug
echo -e "\nHealthcheck: NOK"
exit 1
EOL

git add --chmod=+x healthcheck.sh
git commit -m "Change the logic in healthcheck" -m "Haha, actually this is a bug"
echo ""

## Some random commit again
echo "I'm adding some unrelated commit..." >> file1.txt
git add file1.txt
git commit -m "Add content to file1.txt"
echo ""

echo "file2.txt also wants to be changed" >> file2.txt
git add file2.txt
git commit -m "Add content to file2.txt"
echo -e "\n\n"

## Final words
echo -e "\033[1;34m[INFO]\033[0m Demo repository is ready for bisecting!"
echo -e "You can find it in the \033[1;32mgit_bisect_example\033[0m folder: \033[1;32mcd git_bisect_example\033[0m"
echo -e "You can test if the repository is in a working state with \033[1;32m./healthcheck.sh\033[0m. Run this script for every commit you want to test."
echo -e "To start bisecting, run: \033[1;32mgit bisect start\033[0m"
echo -e "Then, mark the current commit as bad: \033[1;32mgit bisect bad\033[0m"
echo -e "We know that v1.0 was a good commit, so let's mark it as good: \033[1;32mgit bisect good v1.0\033[0m" # Btw: The very first commit can be found with git rev-list --max-parents=0 HEAD
echo -e "This can be done in one command as well: \033[1;32mgit bisect start HEAD v1.0\033[0m"
echo -e "Find the buggy commit!\n"

echo -e "You can also automate this process by running:"
echo -e "\t\033[1;32mgit bisect start HEAD v1.0\033[0m"
echo -e "\t\033[1;32mgit bisect run ./healthcheck.sh\033[0m\n"

echo -e "When you have found the buggy commit, you can look into it with the \033[1;32mgit show\033[0m command."
echo -e "To finish bisecting, run \033[1;32mgit bisect reset\033[0m to return to the original HEAD.\n"
