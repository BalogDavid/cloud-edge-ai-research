# Script 01 — Import OpenRefine exports and convert to Bibliometrix format

**Source:** `scripts/01_import_data.R`

## Purpose

Use the curated CSV files exported from OpenRefine as the analytical inputs, validate their essential Scopus fields, and convert them into Bibliometrix's standardized internal data-frame format.

## Inputs

- `data/processed/scopus_broad_cleaned.csv`
- `data/processed/scopus_focused_cleaned.csv`

## Procedure

1. Load `bibliometrix`, `readr`, and `here`.
2. Check that both curated CSV files exist.
3. Read the curated files and verify that essential Scopus columns are present, including EID, Title, Year, author fields, affiliations, and keyword fields.
4. Convert each curated CSV with `bibliometrix::convert2df(file = ..., dbsource = "scopus", format = "csv")`.
5. Check that conversion preserves the record count and that key Bibliometrix fields (`AU`, `TI`, `PY`) are available.
6. Save the converted data frames as RDS files under `data/processed/bibliometrix/`.

## Outputs

- `data/processed/bibliometrix/scopus_broad_bibliometrix.rds`
- `data/processed/bibliometrix/scopus_focused_bibliometrix.rds`

The current curated files contain 760 broad and 45 focused records, each with 34 Scopus columns. These are checks for this project version, not universal constants in the script.

## Run

```r
source("scripts/01_import_data.R")
```

## Interpretation

This is the first R step in the reproducible analytical pipeline. It starts with the CSV/TSV-style output produced by OpenRefine and converts the curated Scopus data to the structure used by Bibliometrix. It does not perform new semantic cleaning; that curation is documented separately in `openrefine_cleaning.md`.
