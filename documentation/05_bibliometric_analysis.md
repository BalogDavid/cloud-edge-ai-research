# Script 05 — Bibliometric analysis

**Source:** `scripts/05_bibliometric_analysis.R`

## Purpose
Convert Scopus exports to Bibliometrix format, run bibliometric analysis for both datasets, print summary statistics, and save analysis objects for reuse.

## Packages and inputs
Packages: `bibliometrix`, `readr`, `here`. Inputs: both Scopus CSV exports. The script first imports them with `read_csv()` into `broad` and `focused`; those two objects are not subsequently used in the current code because `convert2df()` reads the CSV paths directly.

## Procedure
1. Load packages and read both CSVs.
2. Call `convert2df(file = ..., dbsource = "scopus", format = "csv")` for each export. This converts the Scopus-formatted metadata into Bibliometrix data frames, `broad_data` and `focused_data`.
3. Run `biblioAnalysis()` on each converted data frame, storing `broad_results` and `focused_results`.
4. Call `summary()` on each result with `k = 10` and `pause = FALSE`. `k` requests the top entries for ranked summary tables; `pause = FALSE` avoids interactive pauses.
5. Print both summary objects to the console.
6. Save the analysis objects using `saveRDS()`.

## Outputs
- Console summaries for both datasets.
- `results/broad_bibliometric_results.rds`
- `results/focused_bibliometric_results.rds`

The `results/` directory must exist.

## Run
```bash
Rscript scripts/05_bibliometric_analysis.R
```

## Interpretation and limitations
Indicators are calculated from the metadata in the particular Scopus exports and depend on the Bibliometrix implementation/version. The RDS objects preserve analysis data for Script 06 and may contain extensive bibliographic information; they are excluded from the public repository in the current setup.
