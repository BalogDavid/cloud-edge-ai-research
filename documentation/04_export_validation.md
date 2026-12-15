# Script 04 — Export validation results

**Source:** `scripts/04_export_validation.R`

## Purpose
Create four structured CSV tables containing dataset dimensions and selected validation statistics.

## Packages and inputs
Packages: `readr`, `dplyr`, `tidyr`, `here`. `tidyr` is loaded but no `tidyr` function is used in the current code. Inputs: both Scopus CSV exports.

## Procedure
1. Load packages and import broad and focused datasets.
2. Build `dataset_summary` with one row per dataset and columns for record count (`nrow`), column count (`ncol`), total missing cells (`sum(is.na(...))`), and duplicate EIDs (`sum(duplicated(EID))`).
3. Build `year_summary`: count `Year` in each dataset, add a `Dataset` label with `mutate()`, combine with `bind_rows()`, and select `Dataset`, `Year`, and `Records`.
4. Build `document_summary` in the same way, grouping by `Document Type`.
5. Build `overlap_summary` as a one-row tibble containing the number of shared EIDs from `length(intersect(...))`.
6. Write each object with `write_csv()` to `results/tables/`.
7. Print a completion message.

## Outputs
- `results/tables/dataset_summary.csv`
- `results/tables/publication_years.csv`
- `results/tables/document_types.csv`
- `results/tables/dataset_overlap.csv`

The script assumes `results/tables/` already exists.

## Run
```bash
Rscript scripts/04_export_validation.R
```

## Interpretation
These are compact validation outputs, not the full per-column missingness report from Script 02. The script recalculates its statistics from the current source CSVs.
