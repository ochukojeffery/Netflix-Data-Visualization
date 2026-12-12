library(readr)
library(dplyr)
library(tidyr)
library(ggplot2)

# install.packages(c("readr", "dplyr", "tidyr", "ggplot2"))   # run once if missing

# 1. Load the cleaned data
netflix <- read_csv("Netflix_shows_movies_clean.csv", show_col_types = FALSE)

# 2. One row per genre per title (a title can have several genres)
genre_counts <- netflix %>%
  separate_rows(listed_in, sep = ",\\s*") %>%
  rename(genre = listed_in) %>%
  count(genre, sort = TRUE) %>%
  slice_head(n = 15)

# 3. Bar chart
p <- ggplot(genre_counts, aes(x = n, y = reorder(genre, n), fill = n)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = n), hjust = -0.15, size = 3.5) +
  scale_fill_viridis_c(option = "D", direction = 1) +
  scale_x_continuous(expand = expansion(mult = c(0, 0.1))) +
  labs(
    title = "Top 15 Genres on Netflix (by number of titles)",
    x = "Number of titles",
    y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank()
  )

print(p)

# 4. Save the chart
ggsave("top_genres_R.png", plot = p, width = 10, height = 7, dpi = 150)
