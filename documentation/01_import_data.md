# Script 01 — Import and inspect Scopus datasets

**Source:** `scripts/01_import_data.R`

## Purpose
Load the broad and focused Scopus exports and print basic structural information. This is an inspection step; it does not clean or export data.

## Packages
- `readr`: `read_csv()` imports CSV files.
- `here`: constructs paths relative to the project root.
- `dplyr`: loaded in this script, although no `dplyr` function is used by the current code.

## Inputs
- `data/scopus_broad.csv`
- `data/scopus_focused.csv`

## Procedure
1. Load `readr`, `dplyr`, and `here`.
2. Construct both input paths with `here("data", ...)`.
3. Use `stopifnot(file.exists(...))` to stop if either required file is absent.
4. Import each CSV with `read_csv(..., show_col_types = FALSE)`. The objects are `scopus_broad` and `scopus_focused`.
5. Print `nrow()` and `ncol()` for each dataset to show record and field counts.
6. Print `names()` for each dataset to inspect the available metadata fields.
7. Calculate the total number of missing cells in each dataset with `sum(is.na(...))` and print the totals.

## Outputs
Console output only: dimensions, column names and total missing-cell counts. No files are created.

The export version used during project development contained 760 broad records and 45 focused records, each with 34 columns. These are version-specific values and should be checked again when exports change.

## Run
```bash
Rscript scripts/01_import_data.R
```

## Interpretation
Successful execution confirms that both CSV files can be read and provides a first structural overview. It does not test duplicate records, missing identifiers by column, or search-query validity; later steps address some of these checks.
