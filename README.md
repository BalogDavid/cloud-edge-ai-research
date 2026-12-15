
# Comparative Analysis of Cloud and Edge AI for Real-Time Image Classification

## Overview

This project investigates scientific research related to Cloud AI, Edge AI, and real-time image classification through a reproducible bibliometric analysis.

Two Scopus datasets are analyzed:

- **Broad dataset:** 760 publications covering the wider Edge AI and computer-vision research landscape.
- **Focused dataset:** 45 publications concentrating on cloud-edge computing, image classification, and real-time performance.

The project uses R and Bibliometrix for data processing and bibliometric analysis, Quarto for research documentation, and renv for package environment management.

## Research objectives

- Analyze annual scientific production.
- Identify the most productive authors and relevant sources.
- Examine citation indicators and publication influence.
- Analyze corresponding-author countries.
- Identify frequently occurring author keywords.
- Compare broad and focused research datasets.

## Technologies

- R
- Bibliometrix
- Tidyverse
- Quarto
- renv
- Git

## Project structure

```text
cloud-edge-ai-research/
├── data/
├── scripts/
├── results/
│   ├── tables/
│   └── figures/
├── documentation/
├── website/
├── renv.lock
├── .Rprofile
└── README.md
```

## Installation

1. Install R.
2. Install Quarto.
3. Clone or download this repository.
4. Open the project root in Positron or RStudio.
5. Restore the R package environment:

```r
renv::restore()
```

## Reproducing the analysis

Execute the scripts in numerical order from the project root:

```r
source("scripts/01_import_data.R")
source("scripts/02_data_quality.R")
source("scripts/03_dataset_comparison.R")
source("scripts/04_export_validation.R")
source("scripts/05_bibliometric_analysis.R")
source("scripts/06_export_bibliometric_tables.R")
source("scripts/07_generate_figures.R")
```

Generated tables are stored in `results/tables/`, while visualizations are stored in `results/figures/`.

## Research website

The Quarto website is located in the `website/` directory.

To render it locally:

```bash
cd website
quarto render
```

To preview it:

```bash
quarto preview
```

## Data availability

The bibliographic data were retrieved from Scopus on 13 October 2026.

The availability and redistribution of the original Scopus exports may be subject to database licensing restrictions. Consult the project documentation before redistributing raw bibliographic records.

## Current limitations

- The original search documentation reports 762 broad records and 46 focused records, while the current working datasets contain 760 and 45 records.
- Nine records in the focused dataset fall outside its specified 2021–2025 publication window.
- The bibliometric investigation does not constitute an experimental benchmark of cloud and edge AI performance.

These issues are documented in the research website and should be considered when interpreting the results.