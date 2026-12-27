# Comparative Analysis of Cloud and Edge AI for Real-Time Image Classification

## Overview

This project presents a bibliometric investigation of scientific publications related to Edge AI, cloud-edge computing, and image classification. It uses two complementary Scopus searches: a broad search covering edge-related AI and computer-vision research, and a focused search adding cloud-computing and real-time-performance concepts.

The project uses OpenRefine for data curation, R and Bibliometrix for bibliometric analysis, Quarto for research documentation, and `renv` for R package reproducibility.

## Datasets and search provenance

Both Scopus searches use the publication-year range **2019–2025**, English-language records, and the document types article, conference paper, and book chapter. The searches were executed on **21 October 2026**. The exact queries and search details are recorded in [`documentation/search_strategy.md`](documentation/search_strategy.md).

The original search documentation recorded 762 broad and 46 focused results. The curated working datasets used by the current R workflow contain 760 broad and 45 focused records. These are distinct stages/counts and should not be conflated. The available project materials do not establish a complete record-by-record reconciliation of the count differences; therefore, the differences are disclosed rather than attributed to a specific cause.

| Dataset | Curated records used in analysis | Purpose |
|---|---:|---|
| Broad | 760 | Wider edge-related AI and computer-vision research landscape |
| Focused | 45 | More specific cloud/edge, image-classification, and real-time research |

The focused query is not guaranteed to be a strict subset of the broad query because the query expressions use different term combinations.

## Research objectives

- Analyze annual scientific production.
- Identify productive authors and relevant sources.
- Examine citation indicators and publication influence.
- Analyze corresponding-author countries.
- Identify frequently occurring author keywords.
- Compare the broad and focused datasets.

## Project structure

```text
cloud-edge-ai-research/
├── data/
│   ├── scopus_broad.csv
│   ├── scopus_focused.csv
│   └── processed/
│       ├── scopus_broad_cleaned.csv
│       ├── scopus_focused_cleaned.csv
│       └── bibliometrix/
├── scripts/                 # Seven R pipeline scripts
├── results/
│   ├── tables/
│   └── figures/
├── documentation/           # Method, cleaning, and script documentation
├── tikz/                    # TikZ/PGFPlots source and compiled outputs
├── website/                 # Quarto website source
├── renv.lock
├── setup.R
└── README.md
```

## Software and environment

The project was developed with R 4.6.2 and Bibliometrix 5.6.0. The dependency lockfile is `renv.lock`.

Open the project root in RStudio or Positron and restore the project library:

```r
install.packages("renv") # only if renv is not installed
renv::restore()
```

The exact versions of the other installed tools can vary by machine. Record the local Quarto and operating-system versions in `documentation/software_environment.md` when preparing a reproducibility hand-off.

## Data preparation with OpenRefine

The original Scopus CSV exports are retained as source inputs. OpenRefine-curated CSV files are stored under `data/processed/` and are the inputs to the R pipeline.

The curation covered:

- **Author Keywords and Index Keywords:** multi-valued fields were split temporarily for inspection and clustering, then joined back using semicolons so each publication remained one row.
- **Affiliations:** values were split temporarily for inspection and clustering, then rejoined. The visible spacing issue `forInformation` was corrected to `for Information`.
- **Authors and Author full names:** whitespace around semicolon-separated values was normalized; author order was preserved.
- **Author(s) ID:** retained unchanged because these are identifiers.

Clustering suggestions were reviewed as curation decisions. Clustering does not independently prove that two authors or institutions are identical. See [`documentation/openrefine_cleaning.md`](documentation/openrefine_cleaning.md).

## Reproducing the analysis

Run the scripts from the project root in this order:

```r
source("scripts/01_import_data.R")
source("scripts/02_data_quality.R")
source("scripts/03_dataset_comparison.R")
source("scripts/04_export_validation.R")
source("scripts/05_bibliometric_analysis.R")
source("scripts/06_export_bibliometric_tables.R")
source("scripts/07_generate_figures.R")
```

Script 01 converts the curated Scopus CSV files using `bibliometrix::convert2df()` and creates RDS intermediates. Scripts 02–04 perform data-quality checks and dataset comparisons. Scripts 05–07 run the bibliometric analysis, export tables, and generate figures.

Render the Quarto website from the project root:

```bash
quarto render website
quarto preview website
```

## Generated outputs

- `results/tables/`: validation, comparison, and Bibliometrix tables.
- `results/figures/`: PNG visualizations.
- `results/*.rds`: Bibliometrix analysis objects, where present.
- `data/processed/bibliometrix/*.rds`: converted Bibliometrix data frames.

## Data availability and licensing

Scopus bibliographic exports may be subject to Elsevier/Scopus terms and institutional licensing. Before making this repository public, verify that the raw and curated exports may be redistributed. If redistribution is not permitted, do not publish those CSV files or derived files that reproduce restricted record-level data. Instead, document how an authorized researcher can retrieve the records and reproduce the curation. The repository's `.gitignore` contains rules for selected raw and derived data files, but ignore rules do not remove files already tracked by Git.

## Screening and limitations

A comprehensive manual title-and-abstract screening was not performed. The datasets are therefore treated as search-derived bibliographic datasets for descriptive bibliometric analysis, not as the result of a fully screened systematic review. No exclusion count or PRISMA flow is claimed.

The analysis describes publication metadata and citation/keyword patterns; it does not experimentally benchmark cloud and edge AI runtime performance. See [`documentation/screening_and_selection.md`](documentation/screening_and_selection.md) for the selection limitation and [`documentation/search_strategy.md`](documentation/search_strategy.md) for the search definitions.
