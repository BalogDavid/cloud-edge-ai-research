
# Cloud and Edge AI Research
# Script 05: Bibliometric analysis

library(bibliometrix)
library(readr)
library(here)

# Import Scopus datasets
broad <- read_csv(
  here("data", "scopus_broad.csv"),
  show_col_types = FALSE
)

focused <- read_csv(
  here("data", "scopus_focused.csv"),
  show_col_types = FALSE
)

# Convert Scopus data into bibliometrix format
broad_data <- convert2df(
  file = here("data", "scopus_broad.csv"),
  dbsource = "scopus",
  format = "csv"
)

focused_data <- convert2df(
  file = here("data", "scopus_focused.csv"),
  dbsource = "scopus",
  format = "csv"
)

# Run bibliometric analysis
broad_results <- biblioAnalysis(broad_data)
focused_results <- biblioAnalysis(focused_data)

# Generate summaries
broad_summary <- summary(
  broad_results,
  k = 10,
  pause = FALSE
)

focused_summary <- summary(
  focused_results,
  k = 10,
  pause = FALSE
)

# Display summaries
cat("\nBROAD DATASET BIBLIOMETRIC SUMMARY\n")
print(broad_summary)

cat("\nFOCUSED DATASET BIBLIOMETRIC SUMMARY\n")
print(focused_summary)

# Save analysis objects
saveRDS(
  broad_results,
  here("results", "broad_bibliometric_results.rds")
)

saveRDS(
  focused_results,
  here("results", "focused_bibliometric_results.rds")
)

cat("\nBibliometric analysis completed.\n")
