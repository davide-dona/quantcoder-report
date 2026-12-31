# Towards Local Coding Agents: How Much Precision Does a Small Code LLM Really Need?

LaTeX sources of the report and the presentations for [quantcoder](https://github.com/davide-dona/quantcoder).

<div align="center">
    <strong>
        <a href="https://github.com/davide-dona/quantcoder-report/releases/download/pdfs/report.pdf">View Full Report (PDF)</a>
        &nbsp;·&nbsp;
        <a href="https://github.com/davide-dona/quantcoder-report/releases/download/pdfs/scope.pdf">View Scope Presentation (PDF)</a>
        &nbsp;·&nbsp;
        <a href="https://github.com/davide-dona/quantcoder-report/releases/download/pdfs/final.pdf">View Final Presentation (PDF)</a>
    </strong>
</div>

**Course:** Foundation Models  
**Professors:** Prof. Paolo Rota, Prof. Jacopo Staiano  
**Authors:** Andrea Blushi, Davide Donà

---

## Building

Every push to `main` that changes a document compiles all of them and replaces the PDFs on the [`pdfs` release](https://github.com/davide-dona/quantcoder-report/releases/tag/pdfs). To build one locally, run `latexmk` from the repository root, so it reads `latexmkrc` and finds the shared files in `assets/`:

```bash
latexmk -cd -pdf report/main.tex
latexmk -cd -pdf presentations/scope/main.tex
```

Each PDF and its build files land in a `build/` folder next to the document. In VS Code, LaTeX Workshop picks up the same setup from `.vscode/settings.json`.

On Overleaf, pick the document to build under **Menu → Main document**, and sync through **Menu → GitHub**: pull before you start editing, push when you are done.

## Repository Structure

```
quantcoder-report/
├── report/                 # NeurIPS 2026 report
│   ├── main.tex
│   ├── neurips_2026.sty
│   ├── packages.tex        # packages only the report needs, and named todos
│   └── sections/           # one file per section
├── presentations/
│   ├── setup.tex           # Beamer theme, citations and title block shared by every deck
│   ├── scope/              # main.tex, frames/
│   └── final/              # main.tex
├── assets/                 # shared by every document
│   ├── commands.tex        # notation, shortcuts, and commands that place a result
│   ├── metadata.tex        # title, authors
│   ├── references.bib      # the one bibliography
│   ├── results/            # tables/ and figures/ written by quantcoder's report stage
│   └── unitn-logo.pdf
├── .vscode/settings.json   # LaTeX Workshop recipe that loads latexmkrc
└── latexmkrc               # adds assets/ to the search paths, puts build files in build/
```
