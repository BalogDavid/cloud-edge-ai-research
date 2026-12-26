# Script 07 — Generate bibliometric figures

**Source:** `scripts/07_generate_figures.R`

## Purpose

Generate publication-ready PNG figures from the CSV summary tables exported by Script 06.

## Inputs

The script reads annual production, relevant sources, productive authors, relevant keywords, corresponding-author countries, and most-cited-paper tables from `results/tables/`.

## Outputs

Six PNG figures are written to `results/figures/`:

- `annual_scientific_production.png`
- `broad_top_sources.png`
- `broad_top_authors.png`
- `broad_top_keywords.png`
- `broad_top_countries.png`
- `broad_top_cited_documents.png`

## Run

```r
source("scripts/07_generate_figures.R")
```

The script trims imported table column names before mapping variables, which handles whitespace in Bibliometrix-generated headers.
