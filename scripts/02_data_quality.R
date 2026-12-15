
# Cloud and Edge AI Research
# Script 02: Data quality assessment

library(dplyr)
library(tidyr)
library(here)
library(readr)

# Import datasets
scopus_broad <- read_csv(
  here("data", "scopus_broad.csv"),
  show_col_types = FALSE
)

scopus_focused <- read_csv(
  here("data", "scopus_focused.csv"),
  show_col_types = FALSE
)

# Function to summarize missing values by column
missing_summary <- function(data, dataset_name) {

  data %>%
    summarise(across(everything(), ~ sum(is.na(.)))) %>%
    pivot_longer(
      cols = everything(),
      names_to = "Column",
      values_to = "Missing_values"
    ) %>%
    mutate(
      Dataset = dataset_name,
      Missing_percentage = round(
        Missing_values / nrow(data) * 100, 2
      )
    ) %>%
    select(Dataset, Column, Missing_values, Missing_percentage) %>%
    arrange(desc(Missing_percentage))
}

# Generate summaries
broad_missing <- missing_summary(
  scopus_broad, "Broad"
)

focused_missing <- missing_summary(
  scopus_focused, "Focused"
)

# Display results
cat("\nBROAD DATASET - MISSING VALUES\n")
print(broad_missing, n = 34)

cat("\nFOCUSED DATASET - MISSING VALUES\n")
print(focused_missing, n = 34)

# Check duplicate EIDs
cat("\nDUPLICATE EIDs\n")

cat(
  "Broad:",
  sum(duplicated(scopus_broad$EID)),
  "\n"
)

cat(
  "Focused:",
  sum(duplicated(scopus_focused$EID)),
  "\n"
)

# Check missing EIDs
cat("\nMISSING EIDs\n")

cat(
  "Broad:",
  sum(is.na(scopus_broad$EID)),
  "\n"
)

cat(
  "Focused:",
  sum(is.na(scopus_focused$EID)),
  "\n"
)
