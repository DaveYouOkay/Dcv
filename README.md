# Dcv

A one-page LaTeX resume template with 14 colour themes and one-command builds on Windows, Linux and macOS.

Everything in `main.tex` is example data (Jane Doe, Example Corp…). Replace it with your own and build.

## Features

- **14 colour themes** (Light, Midnight, Sakura, Nordic, Edgerunner…) defined in `resume-themes.sty`. You switch theme at build time without editing `main.tex`.
- **One file to edit:** all your content lives in `main.tex`.
- **Automatic PDF naming:** the build reads your name from `main.tex`, e.g. `output/CV_Doe_Jane_Light.pdf`.
- **Clean workspace:** temporary LaTeX files go to `build/` and PDFs to `output/`.
- **Windows friendly:** double-click `build.bat`, no bash or Perl needed.

## 1. Install LaTeX

### Windows

1. Install **[MiKTeX](https://miktex.org/download)** (simplest) or **[TeX Live](https://tug.org/texlive/windows.html)** (bigger, includes every package).
2. With MiKTeX, open **MiKTeX Console → Settings** and set *"Always install missing packages on-the-fly"*. The first build then downloads the fonts and packages it needs automatically (this takes a few minutes once).
3. Open a **new** terminal (or reboot) so `pdflatex` is on your PATH.

### Linux / macOS

- **Ubuntu/Debian:** `sudo apt install texlive-latex-extra texlive-fonts-extra latexmk`
- **macOS:** `brew install --cask mactex`

`latexmk` is optional: the build script falls back to `pdflatex` if it is missing.

## 2. Customize

1. Open `main.tex` and replace the example content:
   - **Identity & contact** (top of the file): name, role, email, phone, website, GitHub, LinkedIn.
   - **Experience, Projects, Education, Languages, Interests**: copy or delete entries as needed. Each section has a comment that explains its fields.
2. **Photo:** put your picture in `image/` (e.g. `image/me.jpg`) and set `\newcommand{\cvPicture}{image/me.jpg}`. A portrait photo with your face in the upper half works best. You can also just overwrite `image/photo.png`.
3. **Company logos:** put them in `image/` and change the logo argument of each `\cvWorkEvent` (the example uses `image/logo-a.png` and `image/logo-b.png`).
4. Escape special characters: write `\&`, `\%`, `\#`, `\$`, `\_`.

Accented characters such as `é` or `ü` can be typed directly (the file is UTF-8). Make sure your editor saves it as UTF-8.

## 3. Build

| Task | Windows | Linux / macOS |
|---|---|---|
| Build default theme (Light) | double-click `build.bat` | `./build.sh` |
| Build a specific theme | `build.bat theme-sakura` | `./build.sh theme-sakura` |
| Choose the output name | `build.bat theme-sakura MyResume` | `./build.sh theme-sakura MyResume` |
| Build all 14 themes | double-click `build-all.bat` | `./build-all.sh` |
| Delete temporary files | double-click `clean.bat` | `./clean.sh` |
| Delete temp files **and** PDFs | `clean.bat --full` | `./clean.sh --full` |

The `theme-` prefix is optional (`build.bat sakura` works too). Double-clicking `build.bat` opens the PDF when it's done. In PowerShell you can also call the scripts directly: `.\build.ps1 sakura -Open`.

> **Tip:** if PowerShell refuses to run `.ps1` files ("running scripts is disabled"), use the `.bat` files: they bypass the execution policy for these scripts only.

### Available themes

`theme-light` · `theme-midnight` · `theme-plum` · `theme-amethyst` · `theme-orchid` · `theme-slate` · `theme-sakura` · `theme-ivory` · `theme-nordic` · `theme-edgerunner` · `theme-virtua` · `theme-frost` · `theme-emerald` · `theme-aegean`

### Add your own theme

Copy any `\DeclareOption{theme-…}` block in `resume-themes.sty`, rename it and change the hex colours. The build scripts detect new themes automatically.

## Editing in an IDE (optional)

If you use an editor like VS Code + LaTeX Workshop or TeXstudio, compile `main.tex` with **pdfLaTeX**. To change the theme without the scripts, put it in the first line: `\documentclass[theme-sakura]{resume}`.

## Troubleshooting

- **"pdflatex was not found"**: LaTeX isn't installed or the terminal was opened before installing. Open a new terminal.
- **Build fails**: read `build/<name>.log`. Search for the first line starting with `!`. It's usually an unescaped `&`, `%` or `#` in `main.tex`, or a missing image file.
- **Content spills onto a second page**: shorten descriptions, remove an entry, or reduce `margin=1cm` in `main.tex`.

## Project structure

| File | Purpose |
|---|---|
| `main.tex` | Your resume content: **the only file you need to edit** |
| `resume.cls` | Layout and commands (`\cvheader`, `\cvWorkEvent`, `\cvProjectEvent`, `\cvEduEvent`, `\cvtech`, `\cvLanguage`) |
| `resume-themes.sty` | The 14 colour themes |
| `image/` | Profile photo and logos (placeholders included) |
| `build.*`, `build-all.*`, `clean.*` | Build scripts: `.bat`/`.ps1` for Windows, `.sh` for Linux/macOS |

## License

[CC BY-NC-SA 4.0](LICENSE.md). Dcv is based on [Simple Hipster CV](https://github.com/latex-ninja/hipster-cv) by LaTeX Ninja. You may share and adapt it for non-commercial purposes with attribution, under the same license.
