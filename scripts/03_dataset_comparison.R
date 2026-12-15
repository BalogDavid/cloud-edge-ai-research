
# Cloud and Edge AI Research
# Script 03: Dataset comparison

library(readr)
library(dplyr)
library(here)

# Import datasets
broad <- read_csv(
  here("data", "scopus_broad.csv"),
  show_col_types = FALSE
)

focused <- read_csv(
  here("data", "scopus_focused.csv"),
  show_col_types = FALSE
)

# 1. Compare publication years
cat("\nPUBLICATIONS BY YEAR - BROAD\n")
print(
  broad %>%
    count(Year, sort = FALSE)
)

cat("\nPUBLICATIONS BY YEAR - FOCUSED\n")
print(
  focused %>%
    count(Year, sort = FALSE)
)

# 2. Compare document types
cat("\nDOCUMENT TYPES - BROAD\n")
print(
  broad %>%
    count(`Document Type`, sort = TRUE)
)

cat("\nDOCUMENT TYPES - FOCUSED\n")
print(
  focused %>%
    count(`Document Type`, sort = TRUE)
)

# 3. Identify overlapping records
overlapping_eids <- intersect(
  broad$EID,
  focused$EID
)

cat("\nDATASET OVERLAP\n")
cat("Shared EIDs:", length(overlapping_eids), "\n")

# 4. Calculate overlap percentages
cat(
  "Percentage of broad dataset:",
  round(length(overlapping_eids) / nrow(broad) * 100, 2),
  "%\n"
)

cat(
  "Percentage of focused dataset:",
  round(length(overlapping_eids) / nrow(focused) * 100, 2),
  "%\n"
)

# 5. Check duplicate titles
cat("\nDUPLICATE TITLES\n")

cat(
  "Broad:",
  sum(duplicated(tolower(trimws(broad$Title)))),
  "\n"
)

cat(
  "Focused:",
  sum(duplicated(tolower(trimws(focused$Title)))),
  "\n"
)
