# Project documentation

This directory contains documentation for the research search, data preparation, analysis scripts, and reproducibility process.

## Research methodology and data provenance

- `search_strategy.md` — exact Scopus queries, search date, filters, and original versus curated record counts.
- `screening_and_selection.md` — dataset handling and the limitation that comprehensive manual screening was not performed.
- `data_dictionary.md` — explanation of key Scopus fields and identifiers used in the project.
- `software_environment.md` — software versions and environment restoration instructions.
- `openrefine_cleaning.md` — OpenRefine curation operations and limitations.

## R pipeline documentation

The guides describe the reproducible workflow in execution order:

1. `01_import_data.md` — import OpenRefine exports and convert them to Bibliometrix format.
2. `02_data_quality.md` — assess missing values, identifiers, duplicates, and OpenRefine changes.
3. `03_dataset_comparison.md` — compare the curated broad and focused datasets.
4. `04_export_validation.md` — export validation tables.
5. `05_bibliometric_analysis.md` — run Bibliometrix analysis using the converted data.
6. `06_export_bibliometric_tables.md` — export summary tables.
7. `07_generate_figures.md` — generate plots from the exported tables.

Run scripts from the project root. The full pipeline starts with the two CSV files exported from OpenRefine in `data/processed/`. Script 01 uses `convert2df()` to convert those curated Scopus exports into Bibliometrix data frames.
