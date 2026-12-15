
# Cloud and Edge AI Research
# Script 06: Export bibliometric summary tables

library(bibliometrix)
library(readr)
library(here)

# Load analysis objects
broad_results <- readRDS(
  here("results", "broad_bibliometric_results.rds")
)

focused_results <- readRDS(
  here("results", "focused_bibliometric_results.rds")
)

# Recreate summaries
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

# Export selected summary tables
export_summary <- function(summary_object, dataset_name) {

  output_dir <- here("results", "tables")

  tables <- c(
    "MainInformationDF",
    "AnnualProduction",
    "MostProdAuthors",
    "MostCitedPapers",
    "MostProdCountries",
    "TCperCountries",
    "MostRelSources",
    "MostRelKeywords"
  )

  for (table_name in tables) {

    table_data <- summary_object[[table_name]]

    if (!is.null(table_data)) {

      filename <- paste0(
        dataset_name,
        "_",
        tolower(table_name),
        ".csv"
      )

      write_csv(
        as.data.frame(table_data),
        file.path(output_dir, filename)
      )

      cat("Exported:", filename, "\n")
    }
  }
}

# Export both datasets
export_summary(broad_summary, "broad")
export_summary(focused_summary, "focused")

cat("\nAll bibliometric tables exported successfully.\n")
