# Script 02 — Quality assessment of curated datasets

**Source:** `scripts/02_data_quality.R`

## Purpose

Assess missing values, missing or duplicated EIDs, duplicate titles, and changes between raw Scopus exports and OpenRefine-curated exports.

## Inputs

- `data/processed/scopus_broad_cleaned.csv`
- `data/processed/scopus_focused_cleaned.csv`
- Original source files in `data/` for the curation-change comparison.

## Procedure

1. Import the curated CSV files.
2. Calculate missing values and missing percentages by column.
3. Count missing EIDs, duplicated EIDs, and case-insensitive duplicate titles.
4. Compare selected fields in each raw export with its curated counterpart, aligned by row order/EID, to report how many records changed in each field.
5. Export the quality summaries.

## Outputs

- `results/tables/data_quality_missing_values.csv`
- `results/tables/data_quality_record_integrity.csv`
- `results/tables/openrefine_change_summary.csv`

## Run

```r
source("scripts/02_data_quality.R")
```

## Interpretation

Duplicate-title counts are diagnostic only. They do not automatically mean that records should be deleted; duplicates must be checked against identifiers and bibliographic metadata.
