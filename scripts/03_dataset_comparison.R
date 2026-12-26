# Cloud and Edge AI Research
# Script 03: Compare the OpenRefine-curated datasets
# Run after Script 02.

suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(here)
})

broad <- read_csv(here("data", "processed", "scopus_broad_cleaned.csv"), show_col_types = FALSE)
focused <- read_csv(here("data", "processed", "scopus_focused_cleaned.csv"), show_col_types = FALSE)

cat("\nPUBLICATIONS BY YEAR - BROAD\n")
print(broad %>% count(Year, sort = FALSE))
cat("\nPUBLICATIONS BY YEAR - FOCUSED\n")
print(focused %>% count(Year, sort = FALSE))

cat("\nDOCUMENT TYPES - BROAD\n")
print(broad %>% count(`Document Type`, sort = TRUE))
cat("\nDOCUMENT TYPES - FOCUSED\n")
print(focused %>% count(`Document Type`, sort = TRUE))

overlapping_eids <- intersect(as.character(broad$EID), as.character(focused$EID))
cat("\nDATASET OVERLAP\n")
cat("Shared EIDs: ", length(overlapping_eids), "\n", sep = "")
cat("Percentage of broad dataset: ", round(length(overlapping_eids) / nrow(broad) * 100, 2), "%\n", sep = "")
cat("Percentage of focused dataset: ", round(length(overlapping_eids) / nrow(focused) * 100, 2), "%\n", sep = "")

cat("\nDUPLICATE TITLES (case-insensitive)\n")
cat("Broad: ", sum(duplicated(tolower(trimws(broad$Title)))), "\n", sep = "")
cat("Focused: ", sum(duplicated(tolower(trimws(focused$Title)))), "\n", sep = "")
