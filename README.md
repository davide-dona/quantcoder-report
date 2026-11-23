# Towards Local Coding Agents: How Much Precision Does a Small Code LLM Really Need?

LaTeX sources of the report and the presentations for [quantcoder](https://github.com/davide-dona/quantcoder).

<div align="center">
    <strong>
        <a href="report.pdf">View Full Report (PDF)</a>
        &nbsp;·&nbsp;
        <a href="scope.pdf">View Scope Presentation (PDF)</a>
        &nbsp;·&nbsp;
        <a href="final.pdf">View Final Presentation (PDF)</a>
    </strong><br><br>
    <a href="report.pdf">
        <img src="assets/report-preview.png" width="200" alt="Report preview">
    </a>
</div>

**Course:** Foundation Models  
**Professors:** Prof. Paolo Rota, Prof. Jacopo Staiano  
**Authors:** Andrea Blushi, Davide Donà

---

## Building

A pull request to `main` compiles every document and commits the PDFs at the repository root. To build one locally, run `latexmk` from its folder:

```bash
cd report && BIBINPUTS=../assets: latexmk -pdf main.tex
cd presentations/scope && latexmk -pdf main.tex
```

## Repository Structure

```
quantcoder-report/
├── report/                 # NeurIPS 2026 report
│   ├── main.tex
│   ├── neurips_2026.sty
│   ├── preamble/           # packages.tex, commands.tex
│   ├── sections/           # one file per section
│   ├── figures/
│   └── results/tables/
├── presentations/
│   ├── setup.tex           # Beamer theme and title block shared by every deck
│   ├── scope/              # main.tex + frames/
│   └── final/              # main.tex
├── assets/                 # references.bib, logo, report preview
├── report.pdf              # built by CI
├── scope.pdf               # built by CI
└── final.pdf               # built by CI
```
