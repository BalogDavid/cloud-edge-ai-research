# Script 06 — Export Bibliometrix summary tables

**Source:** `scripts/06_export_bibliometric_tables.R`

## Purpose

Recreate the Bibliometrix summaries from the saved analysis objects and export selected summary components as CSV tables.

## Inputs

- `results/broad_bibliometric_results.rds`
- `results/focused_bibliometric_results.rds`

## Outputs

Selected tables for both datasets are written to `results/tables/`, including main information, annual production, productive authors, cited papers, productive countries, country citation indicators, relevant sources, and relevant keywords.

Column names are trimmed before export to avoid whitespace in table headers.

## Run

```r
source("scripts/06_export_bibliometric_tables.R")
```
