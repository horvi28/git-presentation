# Git presentation

It is a web-based presentation created with the help of [reveal.js](https://revealjs.com). The slides are stored in the `slides.md` file in Markdown format, which [reveal.js can render](https://revealjs.com/markdown/) into a fancy HTML slide.

## Watch the presentation

### Browser

You can check it out in your browser here: TODO

### To watch it locally

To view the presentation locally, you need to run a local web server. Simply opening the `index.html` file in a browser will not work (probably due to security issues, as not every browser allows loading local files).

#### Python

The easiest way to do this is probably by using Python:

```bash
python -m http.server 8000
```

Then, open your browser and go to `http://localhost:8000`.

#### Visual Studio Code Live Server extension

1. Install the Live Server extension from the VS Code marketplace.
2. Open your project folder in VS Code.
3. Right-click on `index.html` and select "Open with Live Server" or click on the "Go Live" button in the lower right corner.

This will start a local server and open your presentation in the browser.
It will also update automatically on save.

# learngitbranching.js

* <https://learngitbranching.js.org/>

# Exercises

* Since the presentation itself is a repository, you can directly try out the commands in the presentation.
* Additionally, there are shell scripts in the repository that will create a folder for specific exercises and prepare a nested repository.
  * In the nested repository, you can try out the Git commands.
  * The shell script will also provide instructions for usage.

## git add

* Run the `./git_add_example.sh` script.
* It prepares a subdirectory where there are already some commits and some files in the working directory as well.
* You can play with `git add -p`.

## git bisect

* Run the `./git_bisect_example.sh` script.
* The script will provide instructions on what you should do.
* Be aware that there is a trick: the `healthcheck.sh` script is deleted in the latest commit. You have to reset it first! -> Yet another opportunity to practice.
