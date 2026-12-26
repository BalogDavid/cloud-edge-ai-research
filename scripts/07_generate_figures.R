
# Cloud and Edge AI Research
# Script 07: Generate bibliometric visualizations

library(tidyverse)
library(here)

# --------------------------------------------------
# 0. Figure output directory and saving function
# --------------------------------------------------

figure_dir <- here("results", "figures")

if (!dir.exists(figure_dir)) {
  dir.create(figure_dir, recursive = TRUE)
}

save_plot <- function(plot, filename, width = 10, height = 6) {
  ggsave(
    filename = file.path(figure_dir, filename),
    plot = plot,
    width = width,
    height = height,
    dpi = 300
  )

  cat("Saved:", filename, "\n")
}

# --------------------------------------------------
# 1. Annual scientific production
# --------------------------------------------------

cat("\nGenerating annual scientific production...\n")

broad_years <- read.csv(
  here("results", "tables", "broad_annualproduction.csv"),
  check.names = FALSE
)

focused_years <- read.csv(
  here("results", "tables", "focused_annualproduction.csv"),
  check.names = FALSE
)

# Construct a clean data frame with unique column names.
years <- rbind(
  data.frame(
    Year = as.integer(broad_years[[1]]),
    Articles = as.numeric(broad_years[[2]]),
    Dataset = "Broad"
  ),
  data.frame(
    Year = as.integer(focused_years[[1]]),
    Articles = as.numeric(focused_years[[2]]),
    Dataset = "Focused"
  )
)

p1 <- ggplot(
  years,
  aes(x = Year, y = Articles, fill = Dataset)
) +
  geom_col(position = "dodge") +
  labs(
    title = "Annual Scientific Production",
    x = "Publication year",
    y = "Number of publications",
    fill = "Dataset"
  ) +
  scale_x_continuous(
    breaks = sort(unique(years$Year))
  ) +
  theme_minimal()

save_plot(p1, "annual_scientific_production.png")

# --------------------------------------------------
# 2. Most relevant sources
# --------------------------------------------------

cat("\nGenerating most relevant sources...\n")

broad_sources <- read_csv(
  here("results", "tables", "broad_mostrelsources.csv"),
  show_col_types = FALSE,
  name_repair = "unique"
)

source_col <- names(broad_sources)[1]
article_col <- names(broad_sources)[2]

p2 <- ggplot(
  broad_sources,
  aes(
    x = reorder(
      .data[[source_col]],
      .data[[article_col]]
    ),
    y = .data[[article_col]]
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 Most Relevant Sources - Broad Dataset",
    x = "Source",
    y = "Publications"
  ) +
  theme_minimal()

save_plot(p2, "broad_top_sources.png", 11, 7)

# --------------------------------------------------
# 3. Most productive authors
# --------------------------------------------------

cat("\nGenerating most productive authors...\n")

broad_authors <- read_csv(
  here("results", "tables", "broad_mostprodauthors.csv"),
  show_col_types = FALSE,
  name_repair = "unique"
)

author_col <- names(broad_authors)[1]
count_col <- names(broad_authors)[2]

p3 <- ggplot(
  broad_authors,
  aes(
    x = reorder(
      .data[[author_col]],
      .data[[count_col]]
    ),
    y = .data[[count_col]]
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Most Productive Authors - Broad Dataset",
    x = "Author",
    y = "Publications"
  ) +
  theme_minimal()

save_plot(p3, "broad_top_authors.png")

# --------------------------------------------------
# 4. Most frequent author keywords
# --------------------------------------------------

cat("\nGenerating most relevant keywords...\n")

broad_keywords <- read_csv(
  here("results", "tables", "broad_mostrelkeywords.csv"),
  show_col_types = FALSE,
  name_repair = "unique"
)

keyword_col <- names(broad_keywords)[1]
keyword_count_col <- names(broad_keywords)[2]

p4 <- ggplot(
  broad_keywords,
  aes(
    x = reorder(
      .data[[keyword_col]],
      .data[[keyword_count_col]]
    ),
    y = .data[[keyword_count_col]]
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Most Relevant Author Keywords - Broad Dataset",
    x = "Keyword",
    y = "Occurrences"
  ) +
  theme_minimal()

save_plot(p4, "broad_top_keywords.png")

# --------------------------------------------------
# 5. Corresponding-author countries
# --------------------------------------------------

cat("\nGenerating country production chart...\n")

broad_countries <- read_csv(
  here("results", "tables", "broad_mostprodcountries.csv"),
  show_col_types = FALSE,
  name_repair = "unique"
)

p5 <- ggplot(
  broad_countries,
  aes(
    x = reorder(Country, Articles),
    y = Articles
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top Countries by Corresponding Author",
    x = "Country",
    y = "Publications"
  ) +
  theme_minimal()

save_plot(p5, "broad_top_countries.png")

# --------------------------------------------------
# 6. Most cited documents
# --------------------------------------------------

cat("\nGenerating most cited documents...\n")

broad_citations <- read_csv(
  here("results", "tables", "broad_mostcitedpapers.csv"),
  show_col_types = FALSE,
  name_repair = "unique"
)

p6 <- ggplot(
  broad_citations,
  aes(
    x = reorder(Paper, TC),
    y = TC
  )
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 Most Cited Documents - Broad Dataset",
    x = "Document",
    y = "Total citations"
  ) +
  theme_minimal()

save_plot(p6, "broad_top_cited_documents.png", 12, 8)

# --------------------------------------------------
# 7. Completion
# --------------------------------------------------

cat("\n------------------------------------------\n")
cat("All visualizations generated successfully.\n")
cat("Output directory:", figure_dir, "\n")
cat("------------------------------------------\n")
