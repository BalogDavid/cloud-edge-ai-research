# Script 03 — Dataset comparison

**Source:** `scripts/03_dataset_comparison.R`

## Purpose

Compare publication years, document types, overlap, and duplicate-title indicators in the OpenRefine-curated broad and focused datasets.

## Inputs

- `data/processed/scopus_broad_cleaned.csv`
- `data/processed/scopus_focused_cleaned.csv`

## Procedure

The script reports publication counts by year, document-type distributions, shared Scopus EIDs, overlap percentages, and case-insensitive duplicate-title counts.

## Run

```r
source("scripts/03_dataset_comparison.R")
```

The script prints results to the console. Script 04 exports the main validation summaries as CSV tables.
