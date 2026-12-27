# Data dictionary

The project uses Scopus CSV exports with 34 columns. The exact columns available should be checked against the CSV header because Scopus export fields can vary with export settings.

## Important fields used in the workflow

| Field | Meaning and use |
|---|---|
| `Authors` | Scopus-exported author name string; multiple authors are separated within the field. |
| `Author full names` | Full author names and, where provided by Scopus, associated author identifiers. |
| `Author(s) ID` | Scopus author identifiers; treated as identifiers and left unchanged during OpenRefine curation. |
| `Title` | Publication title; used for descriptive reporting and normalized-title duplicate flags. |
| `Year` | Publication year; used for annual production and year-range validation. |
| `Source title` | Journal, conference, or other publication source. |
| `Document Type` | Scopus document classification, such as Article, Conference Paper, or Book Chapter. |
| `Author Keywords` | Keywords supplied by publication authors. |
| `Index Keywords` | Keywords assigned/indexed by Scopus. |
| `Affiliations` | Affiliation strings associated with the publication's authors. |
| `EID` | Scopus record identifier; used for missing-ID, duplicate-ID, and dataset-overlap checks. |
| `DOI` | Digital Object Identifier, when available. |
| `Cited by` | Citation count recorded in the Scopus export at retrieval time. |
| `References` | Cited-reference metadata, when included in the export. |

## Dataset files

- `data/scopus_broad.csv` and `data/scopus_focused.csv`: original Scopus exports.
- `data/processed/scopus_broad_cleaned.csv` and `data/processed/scopus_focused_cleaned.csv`: OpenRefine-curated exports used by the R scripts.
- `data/processed/bibliometrix/`: RDS objects created by the import/conversion step.

## Interpretation cautions

Scopus metadata may contain missing optional fields. A repeated title is not necessarily a duplicate record. Affiliation text normalization does not prove institutional identity, and author name matching does not prove researcher identity. Citation counts are time-dependent and reflect the Scopus snapshot available at export time.
