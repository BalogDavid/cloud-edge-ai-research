# Script 02 — Data quality assessment

**Source:** `scripts/02_data_quality.R`

## Purpose
Assess missing metadata by column and check for duplicate or missing Scopus EIDs in both datasets.

## Packages
- `dplyr`: summarising and selecting columns.
- `tidyr`: reshaping the missing-value summary with `pivot_longer()`.
- `here`: project-relative paths.
- `readr`: CSV import.

## Inputs
`data/scopus_broad.csv` and `data/scopus_focused.csv`.

## Procedure
1. Load the four packages and import the two datasets.
2. Define `missing_summary(data, dataset_name)`.
3. Inside that function, `summarise(across(everything(), ~ sum(is.na(.))))` counts missing cells for every field.
4. `pivot_longer()` converts the per-column counts into rows with `Column` and `Missing_values`.
5. `mutate()` adds the dataset label and computes `Missing_values / nrow(data) * 100`, rounded to two decimals.
6. `select()` keeps `Dataset`, `Column`, `Missing_values`, and `Missing_percentage`; `arrange(desc(...))` sorts the most incomplete fields first.
7. Call the function for broad and focused data and print all 34 field rows using `print(..., n = 34)`.
8. Count repeated EIDs using `sum(duplicated(data$EID))`.
9. Count missing EIDs using `sum(is.na(data$EID))`.
10. Print both identifier checks for both datasets.

## Outputs
Console summaries only; no files are written. In the export version previously checked, both datasets had zero duplicate EIDs and zero missing EIDs. Total missing cells were 5,895 (broad) and 327 (focused); these totals change if source exports change.

## Run
```bash
Rscript scripts/02_data_quality.R
```

## Interpretation and limitations
Missing optional bibliographic fields do not necessarily invalidate a record. The script reports missingness but does not impute values, remove records, or assess every possible duplicate form. Its duplicate check is specific to EID.
