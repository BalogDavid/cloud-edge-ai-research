
# Cloud and Edge AI Research
# Script 04: Export validation results

library(readr)
library(dplyr)
library(tidyr)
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

# Dataset summary
dataset_summary <- tibble(
  Dataset = c("Broad", "Focused"),
  Records = c(nrow(broad), nrow(focused)),
  Columns = c(ncol(broad), ncol(focused)),
  Missing_values = c(sum(is.na(broad)), sum(is.na(focused))),
  Duplicate_EIDs = c(
    sum(duplicated(broad$EID)),
    sum(duplicated(focused$EID))
  )
)

# Publication year distribution
year_summary <- bind_rows(
  broad %>% count(Year) %>% mutate(Dataset = "Broad"),
  focused %>% count(Year) %>% mutate(Dataset = "Focused")
) %>%
  select(Dataset, Year, Records = n)

# Document type distribution
document_summary <- bind_rows(
  broad %>% count(`Document Type`) %>% mutate(Dataset = "Broad"),
  focused %>% count(`Document Type`) %>% mutate(Dataset = "Focused")
) %>%
  select(Dataset, `Document Type`, Records = n)

# Shared EIDs
overlap_summary <- tibble(
  Shared_EIDs = length(intersect(broad$EID, focused$EID))
)

# Export results
write_csv(
  dataset_summary,
  here("results", "tables", "dataset_summary.csv")
)

write_csv(
  year_summary,
  here("results", "tables", "publication_years.csv")
)

write_csv(
  document_summary,
  here("results", "tables", "document_types.csv")
)

write_csv(
  overlap_summary,
  here("results", "tables", "dataset_overlap.csv")
)

cat("Validation tables exported successfully.\n")
