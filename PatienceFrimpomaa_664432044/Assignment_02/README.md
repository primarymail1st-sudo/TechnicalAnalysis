# Assignment 2 Technical Analysis Preliminary Stage

**Student:** Patience Frimpomaa  
**Roll number:** 664432044  
**Course:** BDA400

## Required deliverables

- [PatienceFrimpomaa_BDA400_A02_Report.docx](PatienceFrimpomaa_BDA400_A02_Report.docx): Word report with the supplied GitHub screenshots embedded and captioned.
- [PatienceFrimpomaa_BDA400_A02_Cover.docx](PatienceFrimpomaa_BDA400_A02_Cover.docx): LMS cover page with the assignment folder link.
- [portfolio.txt](portfolio.txt): one stock symbol per line.
- [load_and_statistics.R](load_and_statistics.R): import functions and descriptive statistics.
- [display_data.R](display_data.R): data display and moving-average charts.
- User-supplied GitHub screenshots are embedded in the Word report; standalone screenshot files are excluded from this repository.

## Run

Open this folder in RStudio and set it as the working directory. Run:

```r
source("setup_packages.R")
source("display_data.R")
```

The data directory contains real Yahoo Finance historical CSVs downloaded on 23 November 2026. The default cached window is calendar year 2023. Script output includes statistics.csv, output_log.txt and stock chart PNGs. The stock loader returns separate data frames inside a symbol-named list.

## Evidence status

The three supplied screenshots document shared GitHub repository creation and its initial state. They are included in both reports with that provenance; they are not two independent student account creations. They do not document R, RStudio or package installation. Those screenshots and each student's own execution verification remain required by the assignment brief.

## AI assistance

The original code, report and calculations were prepared with OpenAI Codex and tested by the assistant on 23 November 2026. Repository evidence and links were updated on 28 November 2026. See [Appendix_AI.md](Appendix_AI.md). Assistant checks do not assert student-performed verification.

## Repository

https://github.com/primarymail1st-sudo/TechnicalAnalysis/tree/main/PatienceFrimpomaa_664432044/Assignment_02
