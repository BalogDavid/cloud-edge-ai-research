
# Cloud and Edge AI Research
# Script 07: Generate bibliometric visualizations

library(tidyverse)
library(here)

# Create a function for saving figures
save_plot <- function(plot, filename, width = 10, height = 6) {
  ggsave(
    filename = here("results", "figures", filename),
    plot = plot,
    width = width,
    height = height,
    dpi = 300
  )
}

# Load exported tables
broad_years <- read_csv(
  here("results", "tables", "broad_annualproduction.csv"),
  show_col_types = FALSE
)

focused_years <- read_csv(
  here("results", "tables", "focused_annualproduction.csv"),
  show_col_types = FALSE
)

# 1. Annual scientific production
years <- bind_rows(
  broad_years %>% mutate(Dataset = "Broad"),
  focused_years %>% mutate(Dataset = "Focused")
)

p1 <- ggplot(years, aes(x = Year, y = Articles, fill = Dataset)) +
  geom_col(position = "dodge") +
  labs(
    title = "Annual Scientific Production",
    x = "Publication year",
    y = "Number of publications",
    fill = "Dataset"
  ) +
  theme_minimal()

save_plot(p1, "annual_scientific_production.png")

# 2. Most relevant sources
broad_sources <- read_csv(
  here("results", "tables", "broad_mostrelsources.csv"),
  show_col_types = FALSE
)

focused_sources <- read_csv(
  here("results", "tables", "focused_mostrelsources.csv"),
  show_col_types = FALSE
)

source_col <- names(broad_sources)[1]
article_col <- names(broad_sources)[2]

p2 <- ggplot(
  broad_sources,
  aes(
    x = reorder(.data[[source_col]], .data[[article_col]]),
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

# 3. Most productive authors
broad_authors <- read_csv(
  here("results", "tables", "broad_mostprodauthors.csv"),
  show_col_types = FALSE
)

author_col <- names(broad_authors)[1]
count_col <- names(broad_authors)[2]

p3 <- ggplot(
  broad_authors,
  aes(
    x = reorder(.data[[author_col]], .data[[count_col]]),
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

# 4. Most frequent author keywords
broad_keywords <- read_csv(
  here("results", "tables", "broad_mostrelkeywords.csv"),
  show_col_types = FALSE
)

keyword_col <- names(broad_keywords)[1]
keyword_count_col <- names(broad_keywords)[2]

p4 <- ggplot(
  broad_keywords,
  aes(
    x = reorder(.data[[keyword_col]], .data[[keyword_count_col]]),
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

# 5. Corresponding-author countries
broad_countries <- read_csv(
  here("results", "tables", "broad_mostprodcountries.csv"),
  show_col_types = FALSE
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

# 6. Most cited documents
broad_citations <- read_csv(
  here("results", "tables", "broad_mostcitedpapers.csv"),
  show_col_types = FALSE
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

cat("\nAll visualizations generated successfully.\n")
