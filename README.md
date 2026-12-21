# Git presentation

This is a web-based presentation created with the help of [reveal.js](https://revealjs.com). The slides are stored in the `slides.md` file in Markdown format, which [reveal.js can render](https://revealjs.com/markdown/) into a fancy HTML slide deck.

## Watch the presentation

### Browser

You can view it in your browser here: <https://horvi28.github.io/git_presentation/>

### To watch it locally

To view the presentation locally, you need to run a local web server. Simply opening the `index.html` file in a browser will not work, because the slides are loaded from the `slides.md` file, and browsers block this for local files (`file://`) for security reasons.

#### Python

The easiest way to do this is by using Python:

```bash
python -m http.server 8000
```

Then, open your browser and go to `http://localhost:8000`.

#### Visual Studio Code Live Server extension

1. Install the **Live Server** extension from the VS Code marketplace.
2. Open your project folder in VS Code.
3. Right-click on `index.html` and select "Open with Live Server" or click on the "Go Live" button in the lower right corner.

This will start a local server and open your presentation in the browser.
It is also updated automatically on save.

### Speaker notes

For the slides most of the explanations are in the speaker notes. To read them:

1. Open the presentation and press `S`.
2. The speaker view opens in a new window with the notes of the current slide, the next slide and a timer.
3. Keep navigating in either window, the other one follows.

Some slides also have a "Demo" part in their notes, with the commands I showed live.

Press `F1` to see all keyboard shortcuts.

## Exercises

* Since the presentation itself is a repository, you can directly try out the commands in the presentation.
* Additionally, there are shell scripts in the repository that will create a folder for specific exercises and prepare a nested repository.
  * In the nested repository, you can try out the presented Git commands.
  * The shell script will also provide instructions for usage.

### git add

* Run the `./git_add_example.sh` script.
* It prepares a subdirectory where there are already some commits and some files in the working directory.
* You can experiment with `git add -p`.

### git bisect

* Run the `./git_bisect_example.sh` script.
* The script will provide instructions on what you should do.

### learngitbranching.js

A really great website to learn Git commands step by step through challenges.

* <https://learngitbranching.js.org/>

### Clone benchmark

The `scripts/clone_benchmark.sh` script measures how the different `git clone` options affect the clone. The comparison table in the presentation was created with it.

```bash
./scripts/clone_benchmark.sh --url <repo-url> --branch <branch>
```

* It clones the repository once for every option, with `--recurse-submodules`, into a temporary directory that is deleted at the end.
* It prints a Markdown table with the number of objects, deltas and files (also for the submodules), the size of the clone and the time.
* Every option is measured only once, so run it more than once if you want to compare the times.
* A big repository can take a while and needs several GiB of free disk space.

## Single-Branch

* To clone a repository as a single branch, use the following command. It will clone the repository by only pulling the `main` branch:

    ```bash
    git clone --single-branch --branch main <repoUrl>
    ```

* To convert an already cloned repository to single-branch:

    ```bash
    git remote set-branches origin main
    ```

* To convert it back to fetching all branches:

    ```bash
    git remote set-branches origin '*'
    ```

* Both commands only change the `remote.origin.fetch` setting in your `.git/config`. When you convert to single-branch, the remote branches you have already fetched stay. `git fetch --prune` does not remove them, because they are outside the new fetch configuration, so delete them with `git branch -r -d origin/<branch_name>`.

#### Why?

* We usually don't care about others' branches, only ours and the `main` branch (at least in a big project).

#### Advantages

* Pull and fetch operations will be much faster.
* Avoid pulling unnecessary data.
* Reduces the burden on the remote server.

#### Disadvantages

* A single-branch clone doesn't know the other remote branches, so `git switch <branch_name>` will fail. If you want to work on another branch, fetch it, add it to the fetch configuration, then switch to it:

    ```bash
    git fetch origin <branch_name>:refs/remotes/origin/<branch_name>
    git remote set-branches --add origin <branch_name>
    git switch <branch_name>
    ```

    After this, the local branch tracks the remote one, so a plain `git pull` and `git push` work as usual.

* To do these steps with one command, you can create an alias for it:

    ```bash
    git config --global alias.workon '!f() { git fetch origin $1:refs/remotes/origin/$1 && git remote set-branches --add origin $1 && git switch $1; }; f'
    ```

    After that, you can use it simply like this: `git workon <branch_name>`.

* The added branches stay in the fetch configuration under their exact names. When such a branch is deleted on the remote (for example after its PR was merged), every `git fetch` and `git pull` fails with `fatal: couldn't find remote ref refs/heads/<branch_name>`. `fetch.prune` doesn't help here. To clean up, reset the fetch configuration to `main` and delete the leftover remote-tracking branch:

    ```bash
    git remote set-branches origin main
    git branch -r -d origin/<branch_name>
    ```

## Recommended config options

Here are some recommended settings that you can add to your global Git config (`~/.gitconfig`).

```ini
### Recommended Settings
[column]
    ui = auto                 # Show branches in columns
[branch]
    sort = -committerdate     # Order branches by recent commit
[help]
    autocorrect = prompt      # If you mistype something, Git will prompt you to run the corrected command
[tag]
    sort = version:refname    # Order tags by version number instead of alphabetically, e.g. v1.10 comes after v1.9
[push]
    autoSetupRemote = true    # Automatically set up your local branch on the remote (useful when you create your branch locally)
    followTags = true         # When pushing a branch, also push annotated tags that are reachable from that branch
[pull]
    rebase = true             # Rebase on pull by default (instead of merge)
[diff]
    algorithm = histogram     # Use the histogram algorithm for better diff results
    colorMoved = plain        # Highlight moved lines in the diff view in a different color
    colorMovedWS = allow-indentation-change # Re-indented lines are also shown as moved
    mnemonicPrefix = true     # Uses more descriptive prefixes in diffs
    renames = copies          # Detect renames and copies in diffs
[commit]
    verbose = true            # Shows the diff in the commit message editor
[merge]
    conflictStyle = zdiff3    # Show the base version in conflicts too, with the common lines moved out

### Optional Settings (Matter of taste)
[fetch]
    prune = true              # Clean up branches on fetch
    pruneTags = true          # Clean up tags on fetch. Note: It also deletes local tags that don't exist on the remote!
[rerere]
    enabled = true            # REuse REcorded REsolution
    autoupdate = true         # Stage the file after it was resolved with rerere
[rebase]
    autoSquash = true         # Enable `rebase --autosquash` by default
    autoStash = true          # Stash your local changes before rebase, re-apply them after
    updateRefs = true         # When rebasing stacked branches, the branches in between move along too
[core]
    untrackedCache = true     # Cache the untracked files, so `git status` doesn't have to scan every directory again
    fsmonitor = true          # Watch file changes in the background for a faster `git status`

### If you use submodules
[status]
    submodulesummary = 3       # Show up to 3 new commits per changed submodule
[diff]
    submodule = log            # Show the submodule commit messages instead of only the hashes
[push]
    recurseSubmodules = check  # Refuse to push if a referenced submodule commit is not pushed yet

### Aliases (Optional)
[alias]
    st = status -sb            # Short status with the branch and its ahead/behind info
    adog = log --all --decorate --oneline --graph
    workon = "!f() { git fetch origin $1:refs/remotes/origin/$1 && git remote set-branches --add origin $1 && git switch $1; }; f"
```

More on the topic:

* <https://blog.gitbutler.com/how-git-core-devs-configure-git/>

## License

The slides and scripts are licensed under the [MIT License](LICENSE). The screenshot and the video in the `assets` folder and the linked images belong to their respective owners.
