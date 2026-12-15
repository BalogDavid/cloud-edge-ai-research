
# Cloud and Edge AI Research
# Script 01: Import and validate Scopus datasets

library(readr)
library(dplyr)
library(here)

# Define dataset paths
broad_path <- here("data", "scopus_broad.csv")
focused_path <- here("data", "scopus_focused.csv")

# Check that both files exist
stopifnot(file.exists(broad_path))
stopifnot(file.exists(focused_path))

# Import datasets
scopus_broad <- read_csv(
  broad_path,
  show_col_types = FALSE
)

scopus_focused <- read_csv(
  focused_path,
  show_col_types = FALSE
)

# Display dataset dimensions
cat("\nBROAD DATASET\n")
cat("Records:", nrow(scopus_broad), "\n")
cat("Columns:", ncol(scopus_broad), "\n")

cat("\nFOCUSED DATASET\n")
cat("Records:", nrow(scopus_focused), "\n")
cat("Columns:", ncol(scopus_focused), "\n")

# Display column names
cat("\nBROAD DATASET COLUMNS:\n")
print(names(scopus_broad))

cat("\nFOCUSED DATASET COLUMNS:\n")
print(names(scopus_focused))

# Check missing values
cat("\nMissing values in broad dataset:",
    sum(is.na(scopus_broad)), "\n")

cat("Missing values in focused dataset:",
    sum(is.na(scopus_focused)), "\n")
