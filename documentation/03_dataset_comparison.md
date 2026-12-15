# Script 03 — Dataset comparison

**Source:** `scripts/03_dataset_comparison.R`

## Purpose
Compare publication years, document types, shared Scopus EIDs, overlap percentages, and duplicate normalized titles.

## Packages and inputs
Packages: `readr`, `dplyr`, `here`. Inputs: `data/scopus_broad.csv` and `data/scopus_focused.csv`, imported as `broad` and `focused`.

## Procedure
1. Load packages and import both CSV files.
2. Use `count(Year, sort = FALSE)` to print publication counts by year for each dataset.
3. Use `count(\`Document Type\`, sort = TRUE)` to print document-type counts ordered by frequency.
4. Use `intersect(broad$EID, focused$EID)` to find EIDs present in both datasets; store them in `overlapping_eids`.
5. Print `length(overlapping_eids)` as the shared-record count.
6. Divide the shared count by `nrow(broad)` and by `nrow(focused)`, multiply by 100, and round to two decimals. The two percentages use different denominators.
7. Normalize titles with `tolower(trimws(Title))`, then count repeated normalized values using `sum(duplicated(...))`.
8. Print duplicate-title counts for both datasets.

## Outputs
Console output only: yearly counts, document-type counts, shared EIDs and percentages, and duplicate-title counts. In the working export version, 15 EIDs were shared (1.97% of broad and 33.33% of focused), and one duplicate normalized title was found in each dataset.

## Run
```bash
Rscript scripts/03_dataset_comparison.R
```

## Interpretation and limitations
The focused dataset should not automatically be described as a strict subset of the broad dataset. The EID comparison measures exact identifier overlap. Title normalization handles case and leading/trailing whitespace but does not identify all near-duplicates or spelling variants.
