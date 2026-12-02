This repo provides a template for writing a LaTeX thesis that conforms to University of Iowa formatting guidelines, including the Graduate College readability (accessibility) standards introduced in fall 2026.

## Getting started

To get started, either clone this repository (this will create a folder on your computer called `my-awesome-thesis` or whatever you want to call it):

```
git clone git@github.com:IowaBiostat/thesis-template.git my-awesome-thesis
```

Alternatively, you can download the [zip file](https://github.com/IowaBiostat/thesis-template/archive/master.zip) and extract the files.

Then:

1. Fill in your title, name, degree, committee, abstracts, etc. in `front.tex`.
2. Update the PDF metadata (title, author, subject, keywords) in the `\hypersetup` block in `thesis.tex`. The readability standards require these.
3. Write your chapters (`chap1.tex`, ...). Start each one with `\Chapter{TITLE}`.

## Building the document

The template must be built with **LuaLaTeX** and requires **TeX Live 2026 or newer** (LaTeX 2025-11-01 or later), which is needed to produce a tagged, accessible PDF. The build stops with a message saying so if your LaTeX is too old. Check your version with `lualatex --version`.

To build, run

```
make
```

or, equivalently, `latexmk`. This runs LuaLaTeX and BibTeX as many times as needed. The PDF and all auxiliary files go in the `build/` folder, so the thesis is `build/thesis.pdf`. `make clean` deletes `build/`. Note that `pdflatex` will no longer work.

This template uses `natbib` to handle references. If you don't already have a reference manager for LaTeX, I suggest using [JabRef](https://www.jabref.org).

## Accessibility

The readability standards require, among other things, alt text for figures and tagged tables. The template provides two commands for this, defined in `newcommands.tex` and illustrated in `chap1.tex`:

- **Figures:** use `\thesisfig[alt text]{file}` instead of `\includegraphics`. The alt text should be plain text describing what the figure shows. If you leave it out, the log will warn you.
- **Tables:** put tables in a `thesistbl` environment and caption them with `\captionof{table}{...}`. The first row is tagged as the header row; for a table with two header rows, add `\tagpdfsetup{table/header-rows={1,2}}` inside the environment. Keep tables simple: no merged cells or nested tables.

Don't load the `caption` or `floatrow` packages, which break tagging. Before you submit, check the final PDF with the free [PAC](https://pac.pdf-accessibility.org/) checker or Adobe Acrobat's accessibility check.

## Contributing

If any guidelines have changed and the style file needs modified, please let me know!

The fall 2026 accessibility updates to the style file were made by Erik Boonstra; see his [uithesis-template](https://github.com/deboonstra/uithesis-template) for a more extensive version of this template.

Last known student to use the pdflatex version of this template and have his/her thesis pass inspection with the Graduate College: Ling Zhang (December 2023).
