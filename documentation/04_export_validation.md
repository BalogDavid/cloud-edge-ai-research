# Script 04 — Export validation results

**Source:** `scripts/04_export_validation.R`

## Purpose

Create reusable CSV tables describing the curated datasets and their overlap.

## Inputs

- `data/processed/scopus_broad_cleaned.csv`
- `data/processed/scopus_focused_cleaned.csv`

## Outputs

- `results/tables/dataset_summary.csv`
- `results/tables/publication_years.csv`
- `results/tables/document_types.csv`
- `results/tables/dataset_overlap.csv`

## Run

```r
source("scripts/04_export_validation.R")
```
