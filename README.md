# Presentation

To view the presentation correctly, you need to run a local web server. Simply opening the `index.html` file in a browser will not work (probably due to security issues local files are not loaded).

## Python

The most easiest way for this, most probably using python:

```bash
python -m http.server 8000
```

Then, open your browser and go to `http://localhost:8000`.

## Visual Studio Code Live Server extension

1. Install the Live Server extension from the VS Code marketplace.
2. Open your project folder in VS Code.
3. Right-click on `index.html` and select "Open with Live Server" or click on the "Go Live" button in the lower right corner.

This will start a local server and open your presentation in the browser.
It is also updated automatically on save.
