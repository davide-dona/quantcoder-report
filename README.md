# Towards Local Coding Agents: How Much Precision Does a Small Code LLM Really Need?

LaTeX sources of the report and the presentations for [quantcoder](https://github.com/davide-dona/quantcoder).

<div align="center">
    <strong>
        <a href="report/report.pdf">View Full Report (PDF)</a>
        &nbsp;·&nbsp;
        <a href="presentations/scope/scope.pdf">View Scope Presentation (PDF)</a>
        &nbsp;·&nbsp;
        <a href="presentations/final/final.pdf">View Final Presentation (PDF)</a>
    </strong><br><br>
    <a href="report/report.pdf">
        <img src="assets/report-preview.png" width="200" alt="Report preview">
    </a>
</div>

**Course:** Foundation Models  
**Professors:** Prof. Paolo Rota, Prof. Jacopo Staiano  
**Authors:** Andrea Blushi, Davide Donà

---

## Building

A pull request to `main` compiles every document and commits each PDF next to its sources. To build one locally, run `latexmk` from the repository root, so it reads `latexmkrc` and finds the shared bibliography:

```bash
latexmk -cd -pdf report/main.tex
latexmk -cd -pdf presentations/scope/main.tex
```

On Overleaf, pick the document to build under **Menu → Main document**.

## Repository Structure

```
quantcoder-report/
├── report/                 # NeurIPS 2026 report
│   ├── main.tex
│   ├── report.pdf
│   ├── neurips_2026.sty
│   ├── preamble/           # packages.tex, commands.tex
│   ├── sections/           # one file per section
│   ├── figures/
│   └── results/tables/
├── presentations/
│   ├── setup.tex           # Beamer theme and title block shared by every deck
│   ├── scope/              # main.tex, frames/, scope.pdf
│   └── final/              # main.tex, final.pdf
├── assets/                 # references.bib (shared), logo, report preview
└── latexmkrc               # adds assets/ to the BibTeX search path
```
