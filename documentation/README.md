# Script documentation

The guides describe the reproducible workflow in execution order:

1. `01_import_data.md` — import OpenRefine exports and convert them to Bibliometrix format.
2. `02_data_quality.md` — assess missing values, identifiers, duplicates, and OpenRefine changes.
3. `03_dataset_comparison.md` — compare the curated broad and focused datasets.
4. `04_export_validation.md` — export validation tables.
5. `05_bibliometric_analysis.md` — run Bibliometrix analysis using the converted data.
6. `06_export_bibliometric_tables.md` — export summary tables.
7. `07_generate_figures.md` — generate plots from the exported tables.
8. `openrefine_cleaning.md` — document the manual OpenRefine preparation stage.

Run scripts from the project root. The full pipeline starts with the two CSV files exported from OpenRefine in `data/processed/`. Script 01 uses `convert2df()` to convert those curated Scopus exports into Bibliometrix data frames.
