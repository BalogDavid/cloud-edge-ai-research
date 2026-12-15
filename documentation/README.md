# Script documentation

Seven guides describe the current R scripts in execution order.

1. `01_import_data.md`
2. `02_data_quality.md`
3. `03_dataset_comparison.md`
4. `04_export_validation.md`
5. `05_bibliometric_analysis.md`
6. `06_export_bibliometric_tables.md`
7. `07_generate_figures.md`

Run scripts from the project root, for example:

```bash
Rscript scripts/01_import_data.R
```

The full workflow requires local input files `data/scopus_broad.csv` and `data/scopus_focused.csv`. Script 05 creates RDS objects used by Script 06; Script 06 creates tables used by Script 07. The raw CSVs, RDS objects and detailed tables are excluded from the current public repository, so a reproducer must obtain authorized Scopus exports and generate these intermediate files locally.
