## Unlocking the Power of Git

Horváth Zsolt

<small>Press <kbd>S</kbd> to open the speaker notes, most of the explanations are there</small>

---

## What is git?

* "Git is a fast, scalable, distributed revision control system"
* "Git - the stupid content tracker" (Linus Torvalds)
* Developed by Linus Torvalds in 2005
* Git is tracked by git: [First commit](https://github.com/git/git/commit/e83c5163316f89bfbde7d9ab23ca2e25604af290)

Notes:

* As all of you already use Git, I just want to go through some basic definitions.
* Actually git itself is also tracked by git

---

### Why git?

<div class="container">
<div class="column">

* Free and open source
* Fast, performs most operations locally
* Efficient in compressing and storing data

</div>
<div class="column">

![](assets/why_git_reddit_post.png)

</div>
</div>

Notes:

* First of all, Git is free and open source.
* It's fast because most operations are performed locally, only pushing, pulling, fetching and cloning need the network. And it is efficient in compressing and storing data.
* So why Git? Because you can't blame AI if you lose your code and can't recover it.

---

## Definitions

<div class="container">
<div class="column">

* **Working directory** - Local files currently checked out. Represents the current state of the project.
* **Staging area** - Temporary space for changes before committing.
* **Repository** - Storage for project files and history (can be local or remote).

</div>
<div class="column">

![](assets/git_areas.svg)

</div>
</div>

Notes:

* The **Working directory** is where the local files are checked out. This is where you make changes.
* The **Staging area**, also called the **Index**, is a temporary space where changes are prepared before committing.
* The **Repository** is a storage for project files and their history, which can be either local or remote.

---

## Under the hood

<div class="container">
<div class="column">

* **Blob** - The content of a file
* **Tree** - A directory: points to blobs and other trees, with their names
* **Commit** - A snapshot: points to a tree and its parent commit(s), with the author and message
* **Branch** - Just a pointer to a commit

</div>
<div class="column">

![](https://git-scm.com/book/en/v2/images/data-model-3.png)

</div>
</div>

<small>Image: [Pro Git book](https://git-scm.com/book/en/v2/Git-Internals-Git-Objects) by Scott Chacon and Ben Straub, CC BY-NC-SA 3.0</small>

Notes:

* Git stores everything as objects, and every object is named by the hash of its content.
* A commit is not a diff, it is a snapshot of the whole project. It points to a tree, which is the root directory of the project.
* If a file doesn't change, the new tree simply points to the same blob.
* The same works for whole directories: `bak` is just a subdirectory in the third commit, with the same content as the whole first commit, so it points to the existing tree.
* The commits point to their parents, and that is how the history is built.
* And a branch? It is just a file with a commit hash in it. That is why creating a branch is so cheap.

Demo:

* `git cat-file -p HEAD` - The commit: tree, parent, author, message
* `git cat-file -p HEAD^{tree}` - The tree: blobs and trees with their names
* `git cat-file -p HEAD:README.md` - The blob: the content of the file

---

## Getting started

```bash
git init
```

Notes:

* That's it. It's that simple.
* To start using Git, you don't need any GitHub, Bitbucket, or other accounts. Just type `git init` in a folder you want to track with Git, and everything is ready. Of course git itself should be installed on your machine.
* Why do I want to emphasize this? Because tracking your side projects with Git is great and can save you from losing changes or help you recover if you mess something up.
* You can add a Git remote later if you want to share your project or collaborate.
* As an example, I keep all my notes in markdown files and track them with Git. Overkill? Maybe, but this way, I can keep all my notes in sync across my devices.
* Fun fact: This presentation is also tracked with Git.

---

## Good commit

* Changes that logically belong together
* Builds independently
* Descriptive commit message
  * You can also include a longer description

```bash
git commit -m "short message" -m "longer message to explain why I did this"
```

Notes:

* A good commit is a unit of changes that logically belong together.
* A commit should build independently, meaning it should not only build together with the next 5 commits. So make sure that every commit in the history results in software that builds.
* It should have a descriptive message, and you can also include a longer description in the commit body.
* In Git, it's hard to lose something that's already committed. Even if there's no pointer to it anymore, it stays in the repository for a while (by default at least 30 days), so you can still get it back with the reflog.

---

## Advanced git add

```bash
git add .                # Add everything in the current folder
git add src              # Add files in a specific folder
git add '*.txt'          # Add all `.txt` files, also in subfolders
git add . ':!*.log'      # Add everything except `.log` files
git add --patch / -p     # Interactive staging, you can add changes hunk by hunk
```

Notes:

* The first command is probably the most used, but there are other options:
  * You can add a specific folder
  * Or you can add specific files
  * You can even exclude files
* But the best is the patch mode
* What is a hunk? It's a block of changes. I'll show you an example.

Demo:

```bash
./git_add_example.sh
cd git_add_example
git add --patch
```

---

### Stash like a pro

```bash
git stash push -m "message" # Stash with a message
git stash push -u           # Stash untracked files as well
git stash list              # Look into stash
git stash show stash@{2}    # Look into a specific stash entry - summary
git stash show -p 2         # Look into a specific stash entry - detailed diff
git stash apply/pop/drop 3  # Apply/pop/drop a specific stash entry
```

Notes:

* You can add a message to a stash entry as well
* By default, `git stash` equals `git stash push`
  * `git stash save` does the same, but it is deprecated
* To stash untracked files, use the `-u` option
* You can list stash entries and view any of them. You can even apply any entry, not just the top one.
* It's recommended to keep the stash clean and use it only for short-term purposes. Anything important should be committed or pushed somewhere. If something stays in the stash for too long, it's probably not needed.

---

## Reset things

```bash
git restore --staged <filename>         # Unstage the given file
git restore --staged .                  # Unstage the current folder
git reset                               # Unstage everything

git restore <filename>                  # Discard your local changes in the file
git restore --source=HEAD~2 <filename>  # Get the file back from an older commit

git revert <commit SHA>                 # Revert a specific commit (creates a new commit)
```

Notes:

* There are many options to unstage changes
* The `restore` command can unstage specific files or folders
* Without `--staged`, `git restore` throws away your local changes in the file. This is the modern replacement of `git checkout -- <filename>`.
* With `--source`, you can get back a file from any commit, without changing the other files.
* The advantage of `git revert` is that it's non-destructive. You can revert a buggy commit without rewriting the Git history.

---

## Don't lose your HEAD

* **HEAD** - Points to the currently checked out commit
* **ORIG_HEAD** - A backup reference to HEAD before drastic changes
* **FETCH_HEAD** - The most recently fetched branch
* **MERGE_HEAD** - The commit(s) being merged with `git merge`
* **CHERRY_PICK_HEAD** - The commit being cherry-picked

```bash
git reflog  # View the history of HEAD
```

Notes:

* You probably already know what HEAD is: a pointer to the commit you have currently checked out, usually the last commit of your current branch.
* Besides HEAD, there are other pointers:
  * **ORIG_HEAD** is the most important. Before drastic changes (like rebase, merge, or reset), Git creates a backup of HEAD so you can recover from any changes.
  * The others are less commonly used, but they are listed here for reference.
* What's more interesting is that the history of HEAD is stored too, by default for 90 days. That is the `git reflog`. I'll show examples of this later.

More info:

* <https://www.atlassian.com/git/tutorials/refs-and-the-reflog>

---

## Integrating changes

Merge or rebase?

---

## Merge

* Creates a special merge commit, which has two parents (unless it can fast-forward)
* Does not overwrite the history, but can lead to a messy history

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

---

## Rebase

* Results in a much cleaner project history
* BUT: Rewrites the history!
  * Use with caution
* Golden rule: Only for private branches
  * `git push --force-with-lease --force-if-includes`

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
  * If you do, push your changes with `git push --force-with-lease --force-if-includes`
  * `--force-with-lease` only overwrites the remote branch if it is still where you last saw it. But if something fetched in the meantime (for example your IDE in the background), your remote-tracking branch is updated and the check passes, even though you have never seen those changes.
  * `--force-if-includes` (since Git 2.30) closes this gap: it only allows the push if the remote changes are already part of your branch.

---

## Conflict resolution

```bash
git restore --ours <file>    # Take our version of the file
git restore --theirs <file>  # Take their version of the file
git mergetool                # Resolve the conflicts in a merge tool

git merge --abort            # Give up and go back to the state before the merge
git rebase --abort           # Same for rebase
```

Notes:

* With `--ours` and `--theirs`, you can take one side of the conflict for the whole file.
  * Careful: during a rebase, they are swapped! "Ours" is the branch you rebase onto, and "theirs" is your own commit. The rebase replays your commits on top of the other branch, so from git's point of view, that branch is "ours".
* `git mergetool` opens the conflicting files one by one in a merge tool, you can set yours with the `merge.tool` config.
* If it gets messy, you can always abort and start again.

---

## Interactive rebase

* Clean up your branch before push
* Squash commits (merge two commits into one)
* Fix older commits (fixup)

```bash
pick    # Use the commit as it is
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
git reset --hard HEAD~2      # Reset the last two commits, discard changes
```
<!-- .element: class="fragment" -->

```bash
git reset --hard ORIG_HEAD   # Recover with ORIG_HEAD
```
<!-- .element: class="fragment" -->

```bash
git reflog                   # Shows the history of HEAD
git reset --hard HEAD@{2}    # Go back 2 entries in the reflog
```
<!-- .element: class="fragment" -->

```bash
git reset --hard origin/main     # Reset back to the state of main on the remote
```
<!-- .element: class="fragment" -->

Notes:

Let's make it a little bit interactive. I'll describe scenarios, and you can tell me which Git command you would use.

* Have you forgotten to add something in the last commit? - The easiest way is to change it with `git commit --amend`. This allows you to add something to the last commit and edit the commit message at the same time.
* You want to split the last commit into two commits. - You can use either `git reset --soft` or `git reset --mixed`, depending on whether you want your changes staged or unstaged. As we want to create two new commits, it makes sense to use `--mixed` and add only those files to the staging area again that we want to commit first.

Okay, going harder.

* Let's say you completely want to remove your last two commits. - You can do that with `git reset --hard`.
* Then you realize that you still want those two commits. - You can recover with `ORIG_HEAD`. As I said, it is really hard to lose something that is already committed.
* What if you messed up a rebase and want to recover, but you've already made other changes, so ORIG_HEAD can't save you? - You can use `git reflog`
* Everything is messed up, and you want to have the same state as on origin.

---

## Demo time

[learngitbranching.js](https://learngitbranching.js.org/?NODEMO)

```bash
git commit                  # Let's commit something
git branch b1               # Create a branch
git commit                  # Another commit on main
git switch b1
git commit                  # Make two commits there
git commit                  # Now we have changes on main that we don't have on our branch
git switch --detach HEAD~2  # Let's go back because I want to create another branch (DETACHED HEAD)
git switch -c b2            # Create a new branch and directly switch to it with the -c option
git commit
git switch b1               # Let's go back to b1
```

Notes:

* Okay, I've talked about a lot of stuff. Let's put it together.
* If you don't know "learngitbranching", it's a great tool to learn Git, as the name suggests.
* It also visualizes what happens under the hood after our commands.
* I use `git switch` here instead of `git checkout`. `git checkout` still works, but it does two different jobs: switching branches and restoring files. Since Git 2.23, `git switch` and `git restore` split these up.
* `git switch` doesn't leave you on a detached HEAD by accident, you have to ask for it with `--detach`.

---

## Demo time

[learngitbranching.js](https://learngitbranching.js.org/?NODEMO)

```bash
git merge main          # If we need that specific commit, we can merge main into our branch
git reset --hard HEAD^  # Ah, it is so ugly, we would rather use rebase
git rebase main         # Rebase on main
git rebase -i main      # Change the order. Why? ...
git commit --amend      # ...because I forgot to add something to C4
git cherry-pick C6      # Let's say I need that commit from C6
git revert HEAD         # But I don't really need it, I just want to test it
git reset --hard main~3 # Oh, I messed up everything, let's go back to the beginning
```

Notes:

* As you can see, the commits still exist, there are just no pointers pointing to them.

---

## Random tips

```bash
git mv                             # Moves a file and stages the change in one step
git log --oneline                  # More concise view of the commits
git log -1 <file>                  # Shows the last commit when 'file' was modified
git log --follow <file>            # Shows the history of 'file', even across renames
git log --diff-filter=D -- <file>  # Shows when 'file' was deleted
git show --name-only --pretty=""   # Shows the modified files' names only
```

Notes:

* `git mv` = `mv` + `git add`. Git doesn't store renames, it detects them from the content.
* But use it for case-only renames (`File.txt` -> `file.txt`): on Windows and macOS, a case-only `mv` is invisible to git.
* `git log <file>` stops at a rename, `--follow` continues before it.
* You can get the last x commits when a file was modified.
Or you can even figure out in which commit a certain file was deleted.

Demo:

* The difference between `mv` and `git mv`
* `git log -4 index.html`

---

## Find a bug

```bash
git bisect start             # Start bisect
git bisect bad HEAD          # Mark HEAD as bad
git bisect good <commit-id>  # Mark the good commit

git bisect start HEAD v1.0   # Start a bisect between HEAD and v1.0
git bisect run ./test.sh     # Automate the bisecting

git bisect old/new           # Alternative terms
```

Notes:

* There is a `healthcheck.sh` script in the repo, which returns true if the repo is in a working state, and false if not. Besides that, it also echoes "OK" or "NOK".
  * Under the hood, it is just an `exit 0` or `exit 1`.
  * But the good thing is that we can use this script to automate bisecting.
* Let's find the buggy commit.

Demo:

* Prepare the bisecting repo:

  ```bash
  ./git_bisect_example.sh
  cd git_bisect_example
  ./healthcheck.sh
  git reset --hard HEAD^
  ```

* Bisecting
  * Manual
    * Start bisect: `git bisect start`
    * Mark bad commit: `git bisect bad HEAD`
    * Mark good commit: `git bisect good v1.0`
  * Do this automatically
    * You can also directly mark the bad and good commit: `git bisect start HEAD v1.0`
    * To run bisect automatically: `git bisect run ./healthcheck.sh`

---

## Fix with interactive rebase

* Option 1: Create a new commit, then rebase

  ```bash
  git commit -m "Fix bug"
  git rebase -i <commit-id>~1
  ```

* Option 2: Use the `--fixup` and `--autosquash` features

  ```bash
  git commit --fixup=<commit-id>
  git rebase --autosquash <commit-id>~1
  ```

* Option 3: Rebase with edit mode

  ```bash
  git rebase -i <commit-id>~1  # Select "edit" for the buggy commit
  # Fix the bug, then:
  git add <file>
  git commit --amend
  git rebase --continue
  ```

Notes:

* Now that we have found the bug in the last example, we can fix it by using `git rebase`.
* There are actually 3 options for that.
* Note the `~1`: the rebase has to start from the parent of the buggy commit, otherwise the buggy commit itself is not part of the rebase, and you can't squash the fix into it.
* Since Git 2.44, `--autosquash` also works without `-i`, so you don't even have to touch the todo list.

Demo:

* After fixing it with rebase, we can go back with the help of reflog.

More info about the autosquash and fixup:

* <https://blog.gitbutler.com/git-autosquash/>

---

## Going remote

Let's speed up cloning

```bash
git clone --depth 1 <repo-url>  # If you don't care about the history, just want the repo
git fetch --unshallow           # Unshallow a clone later

git clone --recurse-submodules --shallow-submodules <repo-url>  # Clone with shallow submodules
git submodule update --init --recursive --depth 1               # Update with shallow submodules

git clone --single-branch --branch main <repo-url>  # Focus on a specific branch

git clone --filter=blob:none <repo-url>  # Clone blobless repository
```

Notes:

* There are a bunch of commands to speed up cloning or overall communication with the remote.
* `--depth 1` - If you don't care about the history, this will only pull the current state of the repo.
* `--shallow-submodules` - Will clone only the latest commit in the submodules, so like `depth 1` for the submodules. You can also use this when updating the submodules.
* `--single-branch` - Useful for working on a specific branch without fetching others.
* `--filter=blob:none` - Ideal when file contents are not immediately needed. However, it makes `git blame` slower, as the history is pulled at that time, not during cloning.
* For really big repositories, Git also ships with `scalar`. `scalar clone <repo-url>` sets up a blobless clone, a file system monitor and background maintenance in one go. Careful: it also sets up a sparse checkout, so at first you only get the files in the top-level directory. Use `git sparse-checkout set <dir>` to get more, or `scalar clone --full-clone` to get everything.
* In an existing repository, `git maintenance start` does the background maintenance part.

More info:

* <https://speakerdeck.com/schacon/so-you-think-you-know-git>

---

## Comparison

| Clone method*                    | Objects | Deltas  | Files | Sub objects | Sub deltas | Sub files |   Size    |  Time  |
| :------------------------------- | :-----: | :-----: | :---: | :---------: | :--------: | :-------: | :-------: | :----: |
| Full repo                        | 572'410 | 403'778 | 5'331 |    4'164    |   2'044    |   1'111   | 367.7 MiB | 0m 51s |
| `--depth 1`                      | 11'456  |  4'042  | 5'331 |    4'156    |   2'042    |   1'111   | 146.5 MiB | 0m 17s |
| `--shallow-submodules`           | 572'410 | 403'778 | 5'331 |    2'140    |    776     |   1'111   | 340.0 MiB | 0m 47s |
| `--single-branch`                | 548'260 | 386'880 | 5'331 |    4'156    |   2'042    |   1'111   | 351.4 MiB | 0m 52s |
| `--filter=blob:none`             | 328'284 | 201'064 | 5'331 |    4'164    |   2'044    |   1'111   | 192.1 MiB | 0m 24s |
| `--filter=tree:0`                | 41'936  |   750   | 5'331 |    4'164    |   2'044    |   1'111   | 163.5 MiB | 0m 25s |
| `--depth 1 --shallow-submodules` | 11'456  |  4'042  | 5'331 |    2'080    |    748     |   1'111   | 118.7 MiB | 0m 19s |
<!-- .element: class="compact-table" -->

<small>*[apache/arrow](https://github.com/apache/arrow), `main` at `87eb47e`, cloned with `--recurse-submodules`</small>

Notes:

* I made some statistics with the clone time and size.
* I used the public Apache Arrow repository, because it has a big history and also submodules. You can reproduce the numbers with `scripts/clone_benchmark.sh`.
* You can see that the fastest option is `--depth 1`, where we don't download any history information. This means that the history takes up a much bigger part of a repository than the current files.
* The `--filter` options are a middle way: you keep the commit history, but the clone is about twice as fast. The missing file contents (and with `tree:0` also the directories) are downloaded later, when you need them.
* The submodules are still cloned with their full history, unless you also use `--shallow-submodules`. That is why the combination is the smallest.
* `--single-branch` hardly helps here. The repository has 162 branches, but most of them share their history with `main`, so there is not much extra to download. It matters more when the other branches have a lot of their own commits.
* These are single measurements, so the times can differ a bit on every run.
* But the fastest clone is not always the best one, see the next slide.

---

## Which clone should I use?

| Use case*                                           | Clone                | Then fetch with |
| :-------------------------------------------------- | :------------------- | :-------------- |
| Daily work                                          | Full clone           | Full fetch      |
| Daily work, huge repository                         | `--filter=blob:none` | Full fetch      |
| Daily work, many people with their own branches\*\* | `--single-branch`    | Full fetch      |
| CI, deleted after the build                         | `--depth 1`          | Don't fetch     |
| CI that needs the history                           | `--filter=tree:0`    | Don't fetch     |

* Avoid shallow fetches and fetching into treeless clones: they are expensive for the server

<small>*Source: [GitHub: a data-driven study on cloning behaviors](https://blog.github.com/open-source/git/git-clone-a-data-driven-study-on-cloning-behaviors/) (2020)<br>
\*\*Not part of the GitHub study, see the next slide</small>

Notes:

* GitHub measured the different clone and fetch options on their servers.
* For the client, the shallow clone is the fastest.
* Their recommendation for daily work is a full clone with full fetches, or a blobless clone for really big repositories.
* Shallow and treeless clones are for CI, where the clone is thrown away after the build.
* The single-branch row is my own recommendation, not from the study. The more people push their own feature branches, the more you save.

---

## Single branch

* Only pull what is necessary!

```bash
# Only main is fetched, now and in the future
git clone --single-branch --branch main <repo-url>

# To work on another branch: fetch it, add it to the fetch config, then switch to it
git fetch origin my-fancy-branch:refs/remotes/origin/my-fancy-branch
git remote set-branches --add origin my-fancy-branch
git switch my-fancy-branch

# Back to a normal clone that fetches all branches
git remote set-branches origin '*'
```

| Command*               | Time |
| :--------------------- | :--: |
| `git pull`             | 26s  |
| `git pull origin main` |  7s  |

<small>*[apache/arrow](https://github.com/apache/arrow), 162 branches, `main` was 250 commits behind, median of 3 runs</small>

Notes:

* As usual, everybody works on their own branch, we don't care about others' branches, only ours and main. So why fetch and pull them?
* Okay, but what does single branch exactly mean? We can either specify a branch of interest at cloning or change it later in the gitconfig.
* The downside is that if we want to check out a branch that only exists on the remote, we first have to tell git about it. Fetch the branch, add it with `git remote set-branches --add`, then a simple `git switch` works and the branch tracks the remote one.
* If you change your mind, `git remote set-branches origin '*'` turns it back into a normal clone, and the next `git fetch` downloads all branches.
* The gain depends on how many branches the repository has and how long ago your last fetch was.

Demo:

* Show the config: `.git/config`
  * `git config --local remote.origin.fetch`
  * Single branch: `+refs/heads/main:refs/remotes/origin/main`
  * All branches: `+refs/heads/*:refs/remotes/origin/*`

---

## Corporate friendly workflow

* Create branches locally, not in JIRA!
* Don't push the branch until it is really necessary!
* Open a PR after you have already tested your changes locally!
  * If something is not testable locally -> Parametrized job!
  * If someone already wants to review your code -> Draft PR!

Notes:

* Why? Because others will download your branch the next time they fetch or pull, and actually no one cares about your new empty branch.
* Only push your branch if you want to share the changes with someone or have already finished your task and want to open a PR.
  * You can even clean up your history with interactive rebase.
  * Remote is not for backup, the commits themselves already protect you from your own mistakes.
* Moreover, you can already test a lot of things locally before pushing.
* Only open a PR when your feature is really ready, so it builds, it passes the unit tests, and so on. If there are things that you can't test locally, but you know that your PR could have an effect on something that is too heavy to run locally, then you can run a parametrized job. And open a PR only after that.
  * If someone wants to start reviewing your code already, while you are still working or testing -> DRAFT PR.

These will result in:

* Decreasing the burden on our resources
* Increasing the quality of our work submitted for review -> By cleaning up, we can also hide all our mistakes
* Saving time for the reviewer
* Overall, communicating with the remote will be faster

---

## Git config

```bash
git config --global column.ui auto             # Show branches in columns
git config --global branch.sort -committerdate # Order branches by recent commit

git config --global diff.algorithm histogram   # Better diff results
git config --global diff.colorMoved plain      # Highlight moved lines

git config --global commit.verbose true        # Show the diff in the commit message editor
git config --global help.autocorrect prompt    # Prompt you to run the corrected command
```

```bash
git config --system
git config --global
git config --local
git config --worktree
```

Notes:

* You can put the branches into columns so more fits on the screen.
* It also makes much more sense to order the branches by recent commit date rather than alphabetical order.
* We can also separate the moved lines from the new lines.
* With `commit.verbose`, you see the diff in the editor while you write the commit message, so you know what you are actually committing. It is not part of the message.
* All the settings I recommend, with comments, are in the README of this presentation's repository.
* Besides `--global`, there are three other options to set your configs:
  * The `--local` option applies only to the current repository.
  * The `--global` option is for your user.
  * The `--system` option is system-wide for all users.
  * The `--worktree` option is a special one, for when you have multiple worktrees in your repository. I won't talk about that now.

Demo:

* Branch
  * `git branch` or `git branch -r`
* Diff
  * Move random lines in a file and show the diff, then set the config
* Autocorrect
  * Mistype `git sttus`

More info:

* <https://blog.gitbutler.com/how-git-core-devs-configure-git/>

---

## Autosetup

```bash
git config --global push.autoSetupRemote true  # Automatically set up your local branch on the remote
```

```console
$ git push
fatal: The current branch my-branch-name has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin my-branch-name
```

Notes:

Demo:

* Autosetup
  * Create a branch: `git switch -c random-branch`
  * Try to push it: `git push`

---

## More config

```bash
git config --global fetch.prune true           # Clean up branches on fetch
git config --global fetch.pruneTags true       # Clean up tags on fetch
git config --global pull.rebase true           # Rebase on pull by default (instead of merge)

git config --global rerere.enabled true        # REuse REcorded REsolution
git config --global rerere.autoupdate true     # Stage the file after it was resolved with rerere
git config --global merge.conflictStyle zdiff3 # Show the original version in conflicts too

git config --global rebase.autoSquash true     # --autosquash by default
git config --global rebase.autoStash true      # Stash your local changes before rebase, re-apply them after
git config --global rebase.updateRefs true     # Stacked branches move along when you rebase
```

Notes:

* `fetch.pruneTags` also deletes your local tags that don't exist on the remote, so push your tags before fetching.
* rerere
  * It stands for **REuse REcorded REsolution**. But what is that?
  * If you have to resolve the same merge conflict multiple times, Git will remember how you resolved that conflict and can auto-apply it.
  * With `autoupdate`, the file resolved by rerere is also staged, so you don't have to `git add` it. You should still check the result.
* zdiff3
  * By default, a conflict only shows the two conflicting versions. With `zdiff3`, you also see the original version in the middle (after the `|||||||` line), so you know who changed what.
* updateRefs
  * If you have stacked branches (a branch based on another feature branch) and you rebase the top one, the branches in between are moved along too. Without it, you would have to rebase them one by one.
  * This is what makes "stacked PRs" practical with plain git: splitting a big feature into small PRs that build on each other, so each one is easier to review.

More info:

* <https://newsletter.pragmaticengineer.com/p/stacked-diffs>

---

## Alias

```bash
git config --global alias.st 'status -sb'
git config --global alias.forcepush 'push --force-with-lease --force-if-includes'
git config --global alias.adog 'log --all --decorate --oneline --graph'

git config --local alias.workon '!f() { git fetch origin $1:refs/remotes/origin/$1 &&
                                        git remote set-branches --add origin $1 &&
                                        git switch $1; }; f'
```

* Use it only when you have already learned the commands
* `!` indicates that the alias should be run as a shell command not as a Git command

Notes:

* What else can you do with your config? Of course create aliases.
* Aliases are great. But my personal recommendation is to only use them for commands you have already learned. Otherwise, when someone asks you to help with Git, you will only remember your aliases and not the underlying command, which the other person obviously doesn't have.
* `git st` gives a short status, with the branch and how many commits it is ahead or behind the remote.
* If `git status` is slow in a big repository, set `core.fsmonitor` and `core.untrackedCache` to `true`. Git then watches the file changes in the background, and still shows the untracked files.
* The `workon` alias is a longer example. It does the steps from the single-branch slide in one go: fetches the branch, adds it to the fetch configuration and switches to it.
* The exclamation mark `!` indicates that the command should be run as a shell command rather than a Git command.
* Personally, I don't use aliases, because I wanted to learn the commands.

Demo:

* status
  * `time git status`
  * `time git status -uno`
* `git workon`

---

## Want to know more?

* `git help git`
* `git help tutorial`
* `git help everyday`
* `curl cheat.sh/git`
* <https://learngitbranching.js.org/>
* <https://git-scm.com/book/en/v2>
* <https://speakerdeck.com/schacon/so-you-think-you-know-git>

Notes:

* If you like examples more, you can use the `curl cheat.sh/git` command to see a cheatsheet. Actually, you can use this command for any command to see some examples of its usage.

---

## Questions?

<div style="display: flex; justify-content: center; align-items: center; height: 50vh;">
  <video controls autoplay muted>
    <source src="assets/tim_robinson_git.mp4" type="video/mp4">
  </video>
</div>

---

## Thank you
