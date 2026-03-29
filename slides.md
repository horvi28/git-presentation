## What is git?

* "Git is a fast, scalable, distributed revision control system"
* "Git - the stupid content tracker" (Linus Torvalds)
* Developed by Linus Torvalds in 2005
* Git is tracked by git: [First commit](https://github.com/git/git/commit/e83c5163316f89bfbde7d9ab23ca2e25604af290)

Notes:

* Actually git itself is also tracked by git

---

### Why git?

<dic class="container">
<div class="column">

* Free and open source
* Fast, do all operations locally
* Efficient in compressing and storing data

</div>
<div class="column">

![](assets/why_git_reddit_post.png)

</div>
</div>

Notes:

* First of all: git is free and open source
* It's fast, since all operations are performed locally, and is also efficient in compressing and storing data.
* So why git? Because you can't blame AI if you can't use it. (or not even know that it exits, as the example shows on the screenshoot)

---

## Definitions

<dic class="container">
<div class="column">

* **Working directory** - Local files currently checked out. Current state of the project.
* **Staging area** - Temporary space for changes before committing
* **Repository** - Storage for project files and history (can be local or remote)

</div>
<div class="column">

![](https://miro.medium.com/v2/resize:fit:1400/1*u9ALdEDSo8oOP-ws-4zB8A.png)

</div>
</div>

Notes:

* As all of you already using git, I just want to go through some basic definitions.
* So **Working directory** is the place where the local files are checked out. This is where you make changes.
* **Staging area** it is also called as **Index** a temporary place before you commiting the changes.
* And **Repository** is a storage for the project files and it's history, this can be etiehr local or remote.

---

## Under the hood

<!-- .slide: data-visibility="hidden" -->

<dic class="container">
<div class="column">

* **Blob** (**B**inary **L**arge **OB**ject) - File content stored as binary object in Git database.
* **Tree** - Represents a directory and its content in Git. Points to blobs and other trees.

</div>
<div class="column">

![](https://git-scm.com/book/en/v2/images/data-model-1.png)

</div>
</div>

---

## Getting started

```bash
git init
```

Notes:

* That's it. That simple.
* To start to using git you don't need any GitHub, Bitbucket whatever account. You just type `git init` in a folder that you want to track by git and everything is ready.
* Why I want to emphasize this? Because tracking your side projects by git is great and could save you from lost changes or recover if you mess up something.
* You can use a git remote later on if you would like to share your project or want to collaborate.
* An example, I'm keeping all of my notes in markdown files and tracking it by git. Overkill? Maybe, but this way I can also keep all of my notes in sync across my devices.
* Fun fact: This presentation is also tracked by git.

---

## Good commit

* Changes which are logically belongs together
* Building
* Descriptive commit message
  * You can also use longer description

```bash
git commit -m "short message" -m "longer message to explain why I have did this"
```

Notes:

* A good commit from my point of view an unit, changes which are logically belongs together.
* A commit should build standalone, I mean not only together with 5 other commits. So make sure the every commit of the history result in a building software.
* And it has a descriptive message, you can even add a commit body to have a longer description.
* In git overall it is really hard to lost something what is alreddy commited. It will be exist in the history forever, just perhaps there is no pointer which points to it.

---

## Advanced git add

```bash
git add .                # Add everything in the current folder
git add dc_fw            # Add files in a specific folder
git add *.txt            # Add every txt file
git add --exclude=*.log  # Exclude specific files
git add --patch / -p     # Interactive staging, you can add changes hunk by hunk
```

Notes:

* The first probably the most used, but what other options do we have.
  * You can add a specific folder
  * Or you can add specific files
  * You can even exclude files
* But the best is the patch option
* What is a hunk? It is a block of changes, I will show you in an example.

---

### Stash like a pro

```bash
git stash save "message"    # Stash with a message
git stash save -u           # Stash untracked files as well
git stash list              # Look into stash
git stash show stash@{2}    # Look into a specific stash entry - summary
git stash show -p 2         # Look into a specific stash entry - detailed diff
git stash apply/pop/drop 3  # Apply/pop/drop the a stash entry
```

Notes:

* You can add a message to a stash entry as well
* If you just type `git stash` the default behavior is the save
* If you want to stash untracked files as well, yo can do with the `-u` option
* You can look list your stash entries and you can look into any of the entries. You can even apply any entry not just the top.
* Overall it is recommended to keep the stash clean and only using it short term. Everything that is needed, should be commited, pushed somwhere. If something lies too long in the stash, then it is probably not needed.

---

## Reset things

```bash
git restore --staged <filename>  # Unstage the given file
git restore --staged .           # Unstage the current folder
git reset                        # Unstage everything
git reset <filename>             # Unstage the changes in a file

git revert <commit SHA>          # Revert a specific commit (this will create a new commit)
```

Notes:

* There is a lot of options to unstage something
* With the `restore` command we can unstage things
* The good thing in `git revert` that is non-descructive, you can revert a buggy commit without rewriting the git history.

---

## Dont't lose your HEAD

* **HEAD** - Points to the last commit
* **ORIG_HEAD** – A backup reference to HEAD before drastic changes
* **FETCH_HEAD** - The most recently fetched branch
* **MERGE_HEAD** - The commit(s) that is being merged with `git merge`
* **CHERRY_PICK_HEAD** - The commit that is being cherry-picked

```bash
git reflog  # The history of HEAD
```

Notes:

* You probably already now what HEAD is, it is apointer which points to the last commit
* Beside HEAD, there are other pointers
* The most important is ORIG_HEAD: Before drastic changes (like rebase, merge or reset), git creates a backup from the HEAD, so we recover from any change.
* The others are not used that many times, I just listed them.
* What is more interesting, beside the ORIG_HEAD, that actually the whole history of HEAD is stored. I will show examples for that later on.

More info: <https://www.atlassian.com/git/tutorials/refs-and-the-reflog>

---

## Conflict resolution

Notes:

* But first let's see what is the two conflict resolution option

---

## Merge

* Creates a special merge commit, which has two parents
* Does not overwrite the history, but could lead to a messy history

```mermaid
gitGraph LR:
    commit id: "A"
    commit id: "B"
    branch feature
    commit id: "C"
    commit id: "D"
    checkout main
    commit id: "E"
    commit id: "F"
    merge feature
```

Notes:

---

## Rebase

* Results in a much cleaner project history
* BUT: Rewrites the history!
  * Use with caution
* Golden rule: Only for private branches
  * `git push --force-with-lease`

```mermaid
gitGraph LR:
    commit id: "A"
    commit id: "B"
    branch feature_old
    commit id: "C" type: REVERSE
    commit id: "D" type: REVERSE
    checkout main
    commit id: "E"
    commit id: "F"
    branch feature
    commit id: "C2"
    commit id: "D2"
```

Notes:

* Rebase is a really great tool
* Golden rule: Don't use rebase on branches that are shared with others, it could break the collaboration.
  * If you do, push your changes with `git push --force-with-lease`

---

## Interactive rebase

* Clean up your branch before push
* Squash commits (merge two commit into one)
* Fixing older commits (fixup)

```bash
pick    # Use the commit as is
reword  # Edit the commit message
squash  # Combine with the previous commit
fixup   # Like squash, but discard this commit's message
edit    # Stop for editing
drop    # Remove the commit
```

Notes:

* I will show an example later

---

## Fixing things up

```bash
git commit --amend           # Attach something to the last commit
```
<!-- .element: class="fragment" -->

```bash
git reset --soft HEAD^       # Reset the last commit, but keep the changes staged
git reset --mixed HEAD^      # Reset the last commit, keep changes unstaged
```
<!-- .element: class="fragment" -->

```bash
git reset --hard HEAD~2      # Reset the last two commit, discard changes
```
<!-- .element: class="fragment" -->

```bash
git reset --hard ORIG_HEAD   # Recover with ORIG_HEAD
```
<!-- .element: class="fragment" -->

```bash
git reflog                   # Stores the whole history of HEAD
git reset --hard HEAD@{2}    # Going back 2 entry in the reflog
```
<!-- .element: class="fragment" -->

```bash
git reset --hard origin/develop  # Reset back to the state of develop on the remote
```
<!-- .element: class="fragment" -->

Notes:

Let's make it a little bit interactive, I'm telling you cases and you can tell me, which git command should I use.

* Have you forgot to add something in the last commit? The easiest way is to change it by `git commit --amend`. Via this you can also add something to the commit and edit the commit message in the same time.
* Do you want to split the last commit to two commits? You can either used `git reset --soft` or `git reset --mixed` depending on if you want to have your changes staged or unstaged.

Okey, going harder.

* Let's say you completely want to remove your last 2 commits, you can do that by `git reset --hard` and going back 2 commit with the HEAD.
* Then you realize that you still want that two commit, you can recover with ORIG_HEAD.
* What if you mess up a rebase and want to recover, but you have already made other things as well, so ORIG_HEAD can't save you.
* Everything messed up you want to have the same state as on origin

---

## Demo time

[learngitbranching.js](https://learngitbranching.js.org/?NODEMO)

Notes:

* Okey I have talked about a lot of stuff, let's put things together.
* If you don't know "learngitbranching", it is a really great tool to learn git, as the name suggest.
* And it also visualize what happening under the hood, after our commands.

Demo:

```bash
git commit              # Okey let's commit something
git branch b1           # Create a branch
git commit              # A commit again on main
git checkout b1
git commit              # Make two commit there
git commit              # Now we have changes, on main which we don't have
git checkout HEAD~2     # Ah let's go back because I want to create another branch (DETACHED)
git checkout -b b2      # Create a new branch and directly check it out
git commit
git checkout b1         # Let's go back to b1
git merge main          # If need that specific commit,w e can merge main into our branch
git reset --hard HEAD^  # Ah it is so ugly, we rather want to use rebase
git rebase main         # Rebase on main
git rebase -i main      # Change the order, why? ...
git commit --ammend     # ..because Ih ave forgot to add something to C4
git cherry-pick C6      # Let's say I need that commit from C6
git revert HEAD         # But I don't really need it, I just want to test it
git reset --hard main~3 # Oh, I have messed up everything
```

* As you can see the commits are still exists just there are no pointer which points to it.

---

## Random tips

```bash
git mv                           # Tells git that you actually moved a file

git log --oneline                # More concise view of the commits
git log -x <file>                # Shows the last x commit when 'file' was modified
git log diff-filter=D -- <file>  # Shows when 'file' was deleted
```

Notes:

* For renaming files always use `git mv`!
* You can get the last x commit, when a file was modified
* And a more advanced one, to figure out in which commit a file was deleted

Demo:

* The difference between `mv` and `git mv`

---

## Find a bug

```bash
git bisect start             # Start bisect
git bisect bad HEAD          # Mark HEAD as bad
git bisect good <commit-id>  # Mark the good commit

git bisect start HEAD v1.0   # Start a bisect between HEAD and v1.0
git bisect run test.sh       # Automate the bisecting

git bisect old/new           # Alternative terms
```

Notes:

Demo:

* `./git_bisect_example.sh`

---

## Fix with interactive rebase

* Option 1: Create a new commit then rebase

  ```bash
  git commit -m "Fix bug"
  git rebase -i <commit-id>
  ```

* Option 2: Use the `--fixup` and `--autosquash` feature

  ```bash
  git commit --fixup=<commit-id>
  git rebase --autosquash
  ```

* Option 3: Rebase with edit mode

Notes:

More info:

* <https://blog.gitbutler.com/git-autosquash/>

---

## Going remote

Let's speed up cloning

```bash
git clone --depth 1 <repo-url>  # If you don't care about the history just want the repo
git pull --unshallow            # Unshallow a clone later

git clone --recurse-submodules --shallow-submodules <repo-url>  # Cloning with shallow submodules
git submodule update --init --recursive --recommend-shallow     # Update with shallow submodules

git clone --single-branch --branch develop <repo-url>  # Focusing only a specific branch

git clone --filter=blob:none <repo-url>  # Clone blobless repository
```

Notes:

* There are a bunch of commands, with which you can speed up the cloning or overall the communication with remote.
* `--depth 1` - if you don't care about the history, this will only pull the current state of the repo.
* `--shallow-submodules` - Will clone only the latest commit in the submodules, so like `depth 1` for the submodules. Similarly you can also use this when updating the submodules.
* `--single-branch` - is helpful for working on a specific branch without fetching others.
* `--filter=blob:none` - I don't want to go into the details, but it is ideal when file contents are not immediately needed. However, it makes `git blame` slower, as the history is pulled at that time, not during cloning.

More info:

* <https://speakerdeck.com/schacon/so-you-think-you-know-git>

---

## Comparison

| Clone method           |   Size    |  Time   |
| :--------------------- | :-------: | :-----: |
| Full repo              |  3.9 GiB  | 13m 25s |
| `--depth 1`            | 59.1 MiB  | 0m 54s  |
| `--shallow-submodules` |  3.9 GiB  | 10m 12s |
| `--single-branch`      | 2.59 GiB  | 7m 58s  |
| `--filter=blob:none`   | 448.4 MiB | 2m 23s  |

Notes:

* I have made some statistics with the checkout time and size.
* I have used the old OD repository on Bitbucket, because that has a quite big history compared to the new repository on GitHub.
* You can see that the most fastest option is the depth 1, where we don't download any history information. Which actually means that the biggest proportion in a repository is the history compared to the actual text files.

---

## Single branch

* Only pull what is necessary!

```bash
git clone --single-branch --branch develop <repo-url>

git pull origin develop  # To pull only develop

git checkout -b my-fancy-branch origin/my-fancy-branch # To checkout a branch from remote
```

| Scenario*               |  Time  |
| :---------------------- | :----: |
| git pull                | 31.09s |
| git pull origin develop | 0.91s  |

*Here the develop was behind origin by 264 commits

Notes:

* As usually everybody working on their own branch, we don't care about other's branches, only ours and the develop. So why to fetch and pull them?
* Okey but what single branch exactly means? We can either specify a branch of interest at cloning or change it later in the gitconfig.
* The downside that if we want to check out a branch which only exists on the remote, we have to specify that in the checkout command.

Demo:

* Show this in the terminal with `--dry-run`
  * `time git pull --dry-run`
  * `time git pull origin develop --dry-run`
* The change in the config and show again: `nano .git/config`

---

## Corporate friendly workflow

* Create branches locally, not in JIRA!
* Don't push the branch until it is really necessary!
* Open a PR after you already tested your changes locally!
  * If something not testable locally -> Parametrized job
  * If someone already wants to review your code -> Draft PR

Notes:

* Why? Because others will download your branch next time when they fetch or pull, and actually no one cares of your new empty branch
* Only push your branch if you want to share the changes with someone or already finished your task and wants to open a PR.
  * You can even cleanup your history with interactive rebase.
  * Remote is not for backup, the commits itself a backup.
* Moreover you can already test a lot of things locally before pushing.
* Only open a PR, when your feature is really ready, so it is building, you have tested against unittest and so on. If there are things that you can't test locally, but you know that your PR could have an effect on e.g. cloe, then you can run parametrized job. And open a PR only after that.
  * Someone wants to start already with the review -> DRAFT PR.

These will result

* Decrease the burden on our resources
* The quality of our work submitted to review will increase
* With that we can save time for the reviewer
* And overall communicating wtih the remote will be faster

---

## Git config

```bash
git config --global column.ui auto             # Show branches in column
git config --global branch.sort -commiterdate  # Order branches by recent commit

git config --global diff.colorMoved plain      # Higlight the moved lines

git config --global help.autocorrect prompt    # Prompt you to run the corrected command
```

```bash
git config --system
git config --global
git config --local
git config --worktree
```

Notes:

* You can put the branches into columns so more fits on the screen
* It also makes much more sense to order the branches by recent commit date rather then alphabetical order
* We can also separate the moved lines from the new lines
* Btw beside `--global` there is 3 other option to set your configs.
  * The `--local` will only apply it on the current repository.
  * The `--global` is for your user
  * Then there is a `--system`, system-wide config for all users
  * And the last one is the `--worktree` is a specific one, if you have multiple worktree in oyur repository. I will not talk about that now.

Demo:

* Branch
  * `git branch` or `git branch -r`
* Diff
  * Move random lines in a file show diff, then set the config
* Autocorrect
  * Mistype `git sttus`

More info:

* <https://blog.gitbutler.com/how-git-core-devs-configure-git/>

---

## Autosetup

```bash
git config --global push.autoSetupRemote true  # Will automatically setup your local branch on the remote
```

```console
$ git push
fatal: The current branch my-branch-name has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin my-branch-name
```

Notes:

* As we have migrated to GitHub, we have to create our branches locally. Which is great, we should have been done before that as well. Why? I will tell you later.
  * But now, every time when you create a branch and want to push it, you get a message that the branch is not exists on the remote.

Demo:

* Autosetup
  * Create a branch: `git checkout -b random`
  * Try to push it: `git push`

---

## More config

```bash
git config --global fetch.prune true        # Clean up branches on fetch
git config --global fetch.pruneTags true    # Clean up tags on fetch
git config --global pull.rebase true        # Rebase on pull by default (instead of merge)

git config --global rerere.enabled true     # REuse REcorded REsolution
git config --global rerere.autoupdate true  # Auto update the REcorded REsolution

git config --global rebase.autoSquash true  # --autosquash by default
git config --global rebase.autoStash true   # Before rebase git saves your stash then re-apply
```

Notes:

* rerere
  * It stands for the **REuse REcorded REsolution**, but what is that?
  * If you haev to resolve the same merge conflict more times, git will remember how you have resovled that conflict and can auto-apply that.
  * autoupdate will automatically update the records

---

## Alias

```bash
git config --global alias.st 'status -uno'
git config --global alias.forcepush 'push --force-with-lease'

git config --local alias.workon '!f() { git checkout -b $1 origin/$1; }; f'
```

* Only use it, when you have learnt the command
* `!` indicates that the alias is a shell command

Notes:

* What other you can do with your config, create aliases
* Aliases, they are great. But my personal recommendation would be to only use it for a command if you have already leart the underlying command. Otherwise when someone ask you to help with git, you will only remember for your aliases and not the underlying command, which the other obvisously doesn't have.
* If speed is really matter for you, then you can create a shorter git status, which does not look for untracked files.
* The exclamation mark `!` indicates that the command should be run as a shell command rather as a git command.

Demo:

* status
  * `time git status`
  * `time git st`
* `git workon`

---

## Want to know more?

* `man git`
* `man gittutorial`
* `man giteveryday`
* `curl cheat.sh/git`
* <https://learngitbranching.js.org/>
* <https://git-scm.com/book/id/v2>
* <https://speakerdeck.com/schacon/so-you-think-you-know-git>

Notes:

* If you like examples more, you can use the `curl cheat.sh/git` command to see some cheatsheet. Actually you can use this command to any command to see some example for the usage.

---

## Questions?

<div style="display: flex; justify-content: center; align-items: center; height: 50vh;">
  <video controls autoplay muted>
    <source src="assets/tim_robinson_git.mp4" type="video/mp4">
  </video>
</div>

---

## Thank you
