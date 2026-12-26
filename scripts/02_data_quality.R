# Cloud and Edge AI Research
# Script 02: Quality assessment of OpenRefine-curated datasets
# Run after Script 01.

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(readr)
  library(here)
})

broad_path <- here("data", "processed", "scopus_broad_cleaned.csv")
focused_path <- here("data", "processed", "scopus_focused_cleaned.csv")
stopifnot(file.exists(broad_path), file.exists(focused_path))

broad <- read_csv(broad_path, show_col_types = FALSE)
focused <- read_csv(focused_path, show_col_types = FALSE)

missing_summary <- function(data, dataset_name) {
  data %>%
    summarise(across(everything(), ~ sum(is.na(.)))) %>%
    pivot_longer(everything(), names_to = "Column", values_to = "Missing_values") %>%
    mutate(
      Dataset = dataset_name,
      Missing_percentage = round(Missing_values / nrow(data) * 100, 2)
    ) %>%
    select(Dataset, Column, Missing_values, Missing_percentage) %>%
    arrange(desc(Missing_percentage))
}

broad_missing <- missing_summary(broad, "Broad")
focused_missing <- missing_summary(focused, "Focused")
missing_table <- bind_rows(broad_missing, focused_missing)

integrity_summary <- bind_rows(
  tibble(
    Dataset = "Broad", Records = nrow(broad), Columns = ncol(broad),
    Missing_EID = sum(is.na(broad$EID) | broad$EID == ""),
    Duplicate_EID = sum(duplicated(broad$EID[!is.na(broad$EID) & broad$EID != ""])),
    Duplicate_Title_Case_Insensitive = sum(duplicated(tolower(trimws(broad$Title))))
  ),
  tibble(
    Dataset = "Focused", Records = nrow(focused), Columns = ncol(focused),
    Missing_EID = sum(is.na(focused$EID) | focused$EID == ""),
    Duplicate_EID = sum(duplicated(focused$EID[!is.na(focused$EID) & focused$EID != ""])),
    Duplicate_Title_Case_Insensitive = sum(duplicated(tolower(trimws(focused$Title))))
  )
)

# Compare raw and curated versions to make the OpenRefine changes auditable.
compare_openrefine_changes <- function(dataset_name, raw_file, curated_file) {
  raw <- read_csv(raw_file, show_col_types = FALSE)
  curated <- read_csv(curated_file, show_col_types = FALSE)
  if (!("EID" %in% names(raw)) || !("EID" %in% names(curated))) {
    stop(dataset_name, ": EID is required to compare raw and curated records.")
  }
  if (!identical(as.character(raw$EID), as.character(curated$EID))) {
    warning(dataset_name, ": EID order or membership differs between raw and curated data.")
  }
  fields <- intersect(c("Author Keywords", "Index Keywords", "Affiliations",
                        "Authors", "Author full names", "Author(s) ID"),
                      intersect(names(raw), names(curated)))
  bind_rows(lapply(fields, function(field) {
    n <- min(nrow(raw), nrow(curated))
    tibble(
      Dataset = dataset_name,
      Field = field,
      Changed_records = sum(as.character(raw[[field]][seq_len(n)]) !=
                              as.character(curated[[field]][seq_len(n)]), na.rm = TRUE),
      Raw_records = nrow(raw),
      Curated_records = nrow(curated)
    )
  }))
}

change_summary <- bind_rows(
  compare_openrefine_changes("Broad", here("data", "scopus_broad.csv"), broad_path),
  compare_openrefine_changes("Focused", here("data", "scopus_focused.csv"), focused_path)
)

output_dir <- here("results", "tables")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
write_csv(missing_table, file.path(output_dir, "data_quality_missing_values.csv"))
write_csv(integrity_summary, file.path(output_dir, "data_quality_record_integrity.csv"))
write_csv(change_summary, file.path(output_dir, "openrefine_change_summary.csv"))

cat("\nDATA QUALITY - RECORD INTEGRITY\n")
print(integrity_summary)
cat("\nOPENREFINE CHANGE SUMMARY\n")
print(change_summary)
cat("\nQuality tables written to results/tables/.\n")
