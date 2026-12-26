# OpenRefine data-curation record

## Purpose and inputs

OpenRefine was used to curate the two Scopus CSV exports before the R/Bibliometrix workflow. The original source files are retained unchanged in `data/` and the OpenRefine exports are stored in `data/processed/`.

- Broad input: 760 records, 34 columns.
- Focused input: 45 records, 34 columns.

## Fields addressed

### Author Keywords and Index Keywords

The semicolon-separated keyword fields were temporarily split into multi-valued cells so that individual keyword values could be inspected with text facets and clustering. OpenRefine's Key Collision method with Fingerprint keying was used to propose groups of potentially equivalent strings. The project curator reviewed the suggestions and merged the groups they judged to be equivalent. The multi-valued fields were then joined with semicolons so that each publication returned to one row.

The clustering output is a suggestion mechanism, not semantic proof. The final canonical labels reflect the curation decisions made in OpenRefine. Related but non-equivalent concepts should remain distinct.

### Affiliations

The semicolon-separated affiliation field was temporarily split to inspect and cluster repeated textual representations. After the reviewed merges, the values were joined with semicolons to restore one row per publication. A visible spacing issue in one affiliation string (`forInformation`) was corrected to `for Information`.

Affiliation strings can encode institution, faculty/department, city, and country. A normalized string should not be interpreted as proof that distinct faculties, campuses, or institutions are the same organization.

### Authors and Author full names

Whitespace around semicolon-separated entries was normalized using GREL. The author order and the original author strings were preserved. Scopus author identifiers embedded in `Author full names` were retained.

### Author(s) ID

Left unchanged because these values are identifiers rather than descriptive text.

## Export files

- `data/processed/scopus_broad_cleaned.csv`
- `data/processed/scopus_focused_cleaned.csv`

## Row-level integrity

The curated exports were checked to retain 760 broad and 45 focused publication rows. Their EID sequence matches the raw exports in the project archive. The R pipeline repeats structural checks and compares raw versus curated field values.

## Reproducibility note

OpenRefine clustering merges are interactive curation decisions. For full reproducibility, retain the OpenRefine project history or export the cluster decision lists alongside the CSV outputs. The CSV files alone preserve the resulting curated values, but not every interactive decision made during curation.
