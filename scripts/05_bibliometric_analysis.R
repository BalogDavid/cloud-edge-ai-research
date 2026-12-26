# Cloud and Edge AI Research
# Script 05: Bibliometric analysis of OpenRefine-curated Bibliometrix data
# Run after Script 01. Script 01 performs convert2df() on the curated CSV exports.

suppressPackageStartupMessages({
  library(bibliometrix)
  library(here)
})

biblio_dir <- here("data", "processed", "bibliometrix")
broad_file <- file.path(biblio_dir, "scopus_broad_bibliometrix.rds")
focused_file <- file.path(biblio_dir, "scopus_focused_bibliometrix.rds")

if (!file.exists(broad_file) || !file.exists(focused_file)) {
  stop("Bibliometrix conversion files are missing. Run scripts/01_import_data.R first.", call. = FALSE)
}

broad_data <- readRDS(broad_file)
focused_data <- readRDS(focused_file)

broad_results <- bibliometrix::biblioAnalysis(broad_data)
focused_results <- bibliometrix::biblioAnalysis(focused_data)

broad_summary <- summary(broad_results, k = 10, pause = FALSE)
focused_summary <- summary(focused_results, k = 10, pause = FALSE)

cat("\nBROAD DATASET BIBLIOMETRIC SUMMARY\n")
print(broad_summary)
cat("\nFOCUSED DATASET BIBLIOMETRIC SUMMARY\n")
print(focused_summary)

results_dir <- here("results")
dir.create(results_dir, recursive = TRUE, showWarnings = FALSE)
saveRDS(broad_results, file.path(results_dir, "broad_bibliometric_results.rds"))
saveRDS(focused_results, file.path(results_dir, "focused_bibliometric_results.rds"))

cat("\nBibliometric analysis completed. Results saved in results/.\n")
