# Cloud and Edge AI Research
# Script 04: Export validation results from curated datasets
# Run after Script 03.

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(here)
})

broad <- read_csv(here("data", "processed", "scopus_broad_cleaned.csv"), show_col_types = FALSE)
focused <- read_csv(here("data", "processed", "scopus_focused_cleaned.csv"), show_col_types = FALSE)

record_summary <- function(data, dataset_name) {
  tibble(
    Dataset = dataset_name,
    Records = nrow(data),
    Columns = ncol(data),
    Missing_values = sum(is.na(data)),
    Missing_EID = sum(is.na(data$EID) | data$EID == ""),
    Duplicate_EIDs = sum(duplicated(data$EID[!is.na(data$EID) & data$EID != ""]))
  )
}

dataset_summary <- bind_rows(
  record_summary(broad, "Broad"),
  record_summary(focused, "Focused")
)

year_summary <- bind_rows(
  broad %>% count(Year) %>% mutate(Dataset = "Broad"),
  focused %>% count(Year) %>% mutate(Dataset = "Focused")
) %>% select(Dataset, Year, Records = n)

document_summary <- bind_rows(
  broad %>% count(`Document Type`) %>% mutate(Dataset = "Broad"),
  focused %>% count(`Document Type`) %>% mutate(Dataset = "Focused")
) %>% select(Dataset, `Document Type`, Records = n)

overlap_summary <- tibble(Shared_EIDs = length(intersect(as.character(broad$EID), as.character(focused$EID))))

output_dir <- here("results", "tables")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
write_csv(dataset_summary, file.path(output_dir, "dataset_summary.csv"))
write_csv(year_summary, file.path(output_dir, "publication_years.csv"))
write_csv(document_summary, file.path(output_dir, "document_types.csv"))
write_csv(overlap_summary, file.path(output_dir, "dataset_overlap.csv"))

cat("Validation tables exported to results/tables/.\n")
