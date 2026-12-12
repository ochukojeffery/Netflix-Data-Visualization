# Netflix Shows & Movies: Data Cleaning, Statistical Analysis and Visualization

**Author:** Ochuko Jeffery Obavbonovbe

An exploratory data analysis (EDA) of Netflix's catalogue of movies and TV shows. The notebook `Netflix_unzip_rename.ipynb` takes the raw dataset from file to findings: it unpacks and renames the data, cleans it, describes it statistically, tests a few hypotheses, and visualizes the main patterns in the catalogue.

---

## Table of Contents

1. [Project Overview](#project-overview)
2. [Dataset](#dataset)
3. [Repository Contents](#repository-contents)
4. [Requirements](#requirements)
5. [How to Run](#how-to-run)
6. [Workflow](#workflow)
7. [Key Findings](#key-findings)
8. [Limitations](#limitations)

---

## Project Overview

The notebook answers questions such as:

- What is the split between movies and TV shows?
- Which countries and genres dominate the catalogue?
- How has the volume of content added per year changed?
- How long are movies, and how many seasons do TV shows usually have?
- Are TV shows newer than movies? Is a title's rating related to its type?

## Dataset

| Item | Detail |
|---|---|
| Input file | `netflix_data.csv` (the notebook also handles the file being a ZIP archive) |
| Cleaned size | 6,223 titles, 14 columns |
| Content types | 4,264 movies and 1,959 TV shows |

**Original columns:** `show_id`, `type`, `title`, `director`, `cast`, `country`, `date_added`, `release_year`, `rating`, `duration`, `listed_in` (genres), `description`.

**Columns added during cleaning and analysis:** `year_added`, `month_added`, `years_to_add`, `duration_num`, `audience`.

> The dataset itself is not included in this repository. Place `netflix_data.csv` in the same folder as the notebook before running it.

## Repository Contents

```
.
├── Netflix_unzip_rename.ipynb   # Main analysis notebook
├── netflix_data.csv             # Input data (add this yourself)
├── netflix_extracted/           # Created by the notebook
│   └── Netflix_shows_movies.csv # Renamed copy of the raw data
└── README.md
```

## Requirements

- Python 3.9+
- Jupyter Notebook or JupyterLab
- Python packages:
  - `pandas`
  - `numpy`
  - `matplotlib`
  - `seaborn`
  - `scipy`

Install with:

```bash
pip install pandas numpy matplotlib seaborn scipy jupyter
```

## How to Run

1. Clone or download this repository.
2. Put `netflix_data.csv` in the project folder.
3. Start Jupyter:
   ```bash
   jupyter notebook Netflix_unzip_rename.ipynb
   ```
4. Choose **Kernel → Restart & Run All**.

## Workflow

### 1. Unzip, rename and load
Creates a `netflix_extracted/` folder. If the source file is a real ZIP archive it is extracted, otherwise the file is copied. The CSV is then renamed to `Netflix_shows_movies.csv` and loaded into a DataFrame.

### 2. Data cleaning
- Missing `director`, `cast` and `country` values are filled with `"Unknown"`.
- Missing `rating` values are filled with `"Not Rated"`.
- Rows with no `date_added` are dropped.
- `date_added` is converted to a datetime, and `year_added` and `month_added` are extracted.
- The result is verified to have zero missing values.

### 3. Descriptive analysis
- Data types, summary statistics, and checks for duplicate rows, `show_id`s and titles (no duplicate rows or IDs; 61 repeated titles).
- Movies vs TV shows, content ratings, top countries and top genres.
- Distribution of release year and year added, plus `years_to_add` (how old a title was when it joined Netflix).
- Movie duration in minutes and TV show duration in seasons.

### 4. Statistical analysis
- Mean, median, mode, standard deviation, variance, range, IQR, skewness and kurtosis for `release_year` and `year_added`.
- Outlier detection on movie duration using the IQR method.
- Correlation matrix of `release_year`, `year_added` and `years_to_add`.
- **Shapiro-Wilk** test for normality of movie duration.
- **Welch's t-test**: are TV shows released more recently than movies?
- **Chi-square test** (with Cramér's V): is rating associated with content type?
- 95% confidence interval for mean movie duration.

### 5. Visualizations
- Top 15 genres by number of titles.
- Top 10 genres split by movies vs TV shows.
- Distribution of content ratings, and ratings by content type.
- Donut chart of titles by audience category (Kids, Older Kids, Teens, Adults, Unrated).

## Key Findings

- **Catalogue mix:** about 69% movies (4,264) and 31% TV shows (1,959).
- **Top countries:** United States (2,603 titles), India (838) and United Kingdom (600).
- **Top genres:** International Movies (1,927), Dramas (1,623) and Comedies (1,113).
- **Ratings:** TV-MA (2,025) and TV-14 (1,695) are the most common, so the catalogue skews toward teen and adult audiences.
- **Movie length:** mean of 99.1 minutes (95% CI: 98.3 to 100.0). 231 movies (5.4%) are outliers outside 42.5 to 158.5 minutes.
- **TV show length:** median of 1 season (mean 1.76, maximum 15).
- **Release years:** strongly left-skewed. The median release year is 2016, but some titles date back decades.
- **Normality:** movie duration is not normally distributed (Shapiro-Wilk p < 0.05).
- **Movies vs TV shows by release year:** TV shows are significantly newer (mean 2015.56 vs 2012.35; Welch's t = -16.15, p < 0.05).
- **Rating and type:** rating is significantly associated with content type (chi-square = 828.07, dof = 14, p < 0.05), with a moderate effect size (Cramér's V = 0.365).

## Limitations

- The dataset has no viewing data, so "top genres" means the genres with the most titles, not the most watched.
- Titles with several countries or genres are counted once under each, so country and genre totals add up to more than the number of titles.
- Rows without a `date_added` were removed, so the analysis covers only titles with a known date added.
- The Shapiro-Wilk test is run on a random sample (up to 5,000 rows, `random_state=42`) for reproducibility.
- The notebook reloads `Netflix_shows_movies_clean.csv` if the kernel is restarted, but never saves that file itself. Run the cleaning cells first, or export the cleaned DataFrame yourself.
