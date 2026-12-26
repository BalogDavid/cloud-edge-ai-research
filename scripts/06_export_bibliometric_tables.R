# Cloud and Edge AI Research
# Script 06: Export Bibliometrix summary tables
# Run after Script 05.

suppressPackageStartupMessages({
  library(bibliometrix)
  library(readr)
  library(here)
})

broad_file <- here("results", "broad_bibliometric_results.rds")
focused_file <- here("results", "focused_bibliometric_results.rds")
if (!file.exists(broad_file) || !file.exists(focused_file)) {
  stop("Bibliometrix result objects are missing. Run scripts/05_bibliometric_analysis.R first.", call. = FALSE)
}

broad_results <- readRDS(broad_file)
focused_results <- readRDS(focused_file)
broad_summary <- summary(broad_results, k = 10, pause = FALSE)
focused_summary <- summary(focused_results, k = 10, pause = FALSE)

export_summary <- function(summary_object, dataset_name, output_dir) {
  table_names <- c(
    "MainInformationDF", "AnnualProduction", "MostProdAuthors", "MostCitedPapers",
    "MostProdCountries", "TCperCountries", "MostRelSources", "MostRelKeywords"
  )
  for (table_name in table_names) {
    table_data <- summary_object[[table_name]]
    if (!is.null(table_data) && length(table_data) > 0) {
      filename <- paste0(dataset_name, "_", tolower(table_name), ".csv")
      output <- as.data.frame(table_data, check.names = FALSE)
      names(output) <- trimws(names(output))
      write_csv(output, file.path(output_dir, filename))
      cat("Exported: ", filename, "\n", sep = "")
    }
  }
}

output_dir <- here("results", "tables")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
export_summary(broad_summary, "broad", output_dir)
export_summary(focused_summary, "focused", output_dir)
cat("\nBibliometrix summary tables exported.\n")
