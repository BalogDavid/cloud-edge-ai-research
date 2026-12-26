# Cloud and Edge AI Research
# Script 01: Import OpenRefine data and convert it to Bibliometrix format
# Run from the project root: source("scripts/01_import_data.R")

suppressPackageStartupMessages({
  library(bibliometrix)
  library(readr)
  library(here)
})

# The OpenRefine exports are the authoritative inputs for the analysis.
broad_path <- here("data", "processed", "scopus_broad_cleaned.csv")
focused_path <- here("data", "processed", "scopus_focused_cleaned.csv")

required_files <- c(broad_path, focused_path)
missing_files <- required_files[!file.exists(required_files)]
if (length(missing_files) > 0) {
  stop(
    "Missing OpenRefine export(s):\n- ",
    paste(missing_files, collapse = "\n- "),
    "\nPlace both cleaned CSV files in data/processed/ and run this script again.",
    call. = FALSE
  )
}

# Read the curated CSVs once for structural checks and record counts.
broad_source <- read_csv(broad_path, show_col_types = FALSE, name_repair = "minimal")
focused_source <- read_csv(focused_path, show_col_types = FALSE, name_repair = "minimal")

required_scopus_columns <- c("EID", "Title", "Year", "Authors", "Author full names",
                             "Author(s) ID", "Affiliations", "Author Keywords", "Index Keywords")

check_columns <- function(data, label) {
  missing_columns <- setdiff(required_scopus_columns, names(data))
  if (length(missing_columns) > 0) {
    stop(label, " is missing expected Scopus column(s): ",
         paste(missing_columns, collapse = ", "), call. = FALSE)
  }
}
check_columns(broad_source, "Broad OpenRefine export")
check_columns(focused_source, "Focused OpenRefine export")

# Preserve the known project record counts as checks, not as hard-coded assumptions.
cat("OpenRefine input files\n")
cat("Broad:   ", nrow(broad_source), " records x ", ncol(broad_source), " columns\n", sep = "")
cat("Focused: ", nrow(focused_source), " records x ", ncol(focused_source), " columns\n", sep = "")

# convert2df() converts the refined Scopus CSV export into Bibliometrix's
# standardized internal data-frame structure. Do not point this step at raw CSVs.
cat("\nConverting broad OpenRefine export to Bibliometrix format...\n")
broad_data <- bibliometrix::convert2df(
  file = broad_path,
  dbsource = "scopus",
  format = "csv"
)

cat("Converting focused OpenRefine export to Bibliometrix format...\n")
focused_data <- bibliometrix::convert2df(
  file = focused_path,
  dbsource = "scopus",
  format = "csv"
)

validate_conversion <- function(converted, source_data, label) {
  if (nrow(converted) != nrow(source_data)) {
    stop(label, " conversion changed the record count: source = ",
         nrow(source_data), "; Bibliometrix = ", nrow(converted), call. = FALSE)
  }
  expected_fields <- c("AU", "TI", "PY")
  missing_fields <- setdiff(expected_fields, names(converted))
  if (length(missing_fields) > 0) {
    stop(label, " Bibliometrix data is missing expected field(s): ",
         paste(missing_fields, collapse = ", "), call. = FALSE)
  }
}
validate_conversion(broad_data, broad_source, "Broad")
validate_conversion(focused_data, focused_source, "Focused")

# Store converted data frames for all subsequent analysis scripts.
biblio_dir <- here("data", "processed", "bibliometrix")
dir.create(biblio_dir, recursive = TRUE, showWarnings = FALSE)
saveRDS(broad_data, file.path(biblio_dir, "scopus_broad_bibliometrix.rds"))
saveRDS(focused_data, file.path(biblio_dir, "scopus_focused_bibliometrix.rds"))

cat("\nConversion completed successfully.\n")
cat("Broad Bibliometrix records:   ", nrow(broad_data), "\n", sep = "")
cat("Focused Bibliometrix records: ", nrow(focused_data), "\n", sep = "")
cat("Converted objects saved in: data/processed/bibliometrix/\n")
