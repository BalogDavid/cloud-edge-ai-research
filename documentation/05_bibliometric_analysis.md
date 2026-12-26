# Script 05 — Bibliometric analysis

**Source:** `scripts/05_bibliometric_analysis.R`

## Purpose

Run Bibliometrix analysis on the data frames converted from the OpenRefine-curated Scopus exports in Script 01.

## Inputs

- `data/processed/bibliometrix/scopus_broad_bibliometrix.rds`
- `data/processed/bibliometrix/scopus_focused_bibliometrix.rds`

These RDS files are created by Script 01 using `bibliometrix::convert2df()` on the curated CSV exports. Script 05 does not read the raw Scopus CSVs directly.

## Procedure

1. Load the converted Bibliometrix data frames.
2. Run `biblioAnalysis()` for each dataset.
3. Generate summaries with `summary(..., k = 10, pause = FALSE)`.
4. Save the analysis objects for Script 06.

## Outputs

- `results/broad_bibliometric_results.rds`
- `results/focused_bibliometric_results.rds`

## Run

```r
source("scripts/05_bibliometric_analysis.R")
```
