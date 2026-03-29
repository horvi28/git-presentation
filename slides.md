## What is git?

* "Git is a fast, scalable, distributed revision control system"
* "Git - the stupid content tracker" (Linus Torvalds)
* Developed by Linus Torvalds in 2005
* Git is tracked by git: [First commit](https://github.com/git/git/commit/e83c5163316f89bfbde7d9ab23ca2e25604af290)

Notes:

According to the [Readme](https://github.com/git/git/blob/master/README.md):

* The name "git" was given by Linus Torvalds when he wrote the very first version. He described the tool as "the stupid content tracker" and the name as (depending on your mood):
  * random three-letter combination
  * stupid. contemptible and despicable. simple.
  * "global information tracker": you're in a good mood, and it actually works for you. Angels sing, and a light suddenly fills the room.
  * "goddamn idiotic truckload of sh*t": when it breaks

---

### Why git?

* Free and open source
* Fast, do all operations locally
* Efficient in compressing and storing data

Notes:

* Git is a free and open source version control system (VCS), that let's you keep track of changes in your files.
* It's fast, since all operations are performed locally, and is also efficient in compressing and storing data.

---

## Definitions

<dic class="container">
<div class="column">

* **Repository** - Storage for project files and history (can be local or remote)
* **Working tree** - Local files currently checked out. Current state of the project.
* **Staging Area** - Temporary space for changes before committing

</div>
<div class="column">

![](https://miro.medium.com/v2/resize:fit:1400/1*u9ALdEDSo8oOP-ws-4zB8A.png)

</div>
</div>

Notes:

* **Commit** - A snapshot of the changes
* **HEAD** - Pointer to the current commit

Staging area also called as **Index**
Alternatively the iamges from here:

![](https://git-scm.com/book/id/v2/images/lifecycle.png)
<https://kodekloud.com/blog/how-git-works/>
<https://imgs.search.brave.com/EhxWoAuU3WVbKIgGArT_YRcruA34JUd8UTaVwUSWjM8/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9iYWNr/bG9nLmNvbS9hcHAv/dGhlbWVzL2JhY2ts/b2ctY2hpbGQvYXNz/ZXRzL2ltZy9ndWlk/ZXMvZ2l0L2Jhc2lj/cy9naXRfd29ya2Zs/b3dfMDAyLnBuZw>
<https://miro.medium.com/v2/resize:fit:1400/1*FpELw_7mZrajGkYWPg73og.png>

---

## Under the hood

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

* That's it. You don't need any GitHub, Bitbucket whatever account. You just type `git init` in a folder that you want to track by git and everything is ready.
* Why I want to emphasize this? Because tracking your side project by git is great and could save you from lost changes or recover if you mess up something.
* And the best things that it is really simple to start using it.
* You can use a git remote later on if you would like to share your project or want to collaborate.
* An example, I'm keeping all of my notes in markdown files and tracking it by git. Overkill? Maybe, but this way I can also keep all of my notes in sync across my devices.

---

## Advanced git add

```shell
git add -p
git add dc_fw*
git add *.txt
git add --exclude=*.log
```

Notes:

* `-p` stand for `--patch` - Interactive staging, you can add changes hunk by hunk
* Hunk: Block of changes in a file diff

TODO: Ezekhez valamiért nincs rendes bash highlight
<https://github.com/highlightjs/highlight.js/issues/1926>

---

## Reset things

```bash
git rm --cached <filename> # Unstage a file
git rm --cached -r .       # Unstage everything in the current folder
git reset --mixed
git restore
```

---

### Stash like a pro

```bash
git stash save "message"
git stash list
git stash show
git stash show -p stash@{2} or git stash show -p 2
```

---
## Want to know more?

* `man git`
* `man gittutorial`
* `man giteveryday`
* <https://git-scm.com/book/id/v2>
