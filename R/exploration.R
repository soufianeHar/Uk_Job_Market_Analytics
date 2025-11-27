library(tidyverse)

# Load data (from R/ folder, go up then into data/)
df <- read_csv("../data/cleanedData.csv")

# --- Basic structure ---
cat("=== STRUCTURE ===\n")
glimpse(df)

# --- Missing values per column ---
cat("\n=== MISSING VALUES ===\n")
print(colSums(is.na(df)))

# --- Salary types ---
cat("\n=== SALARY TYPES ===\n")
print(df %>% count(salaryType, sort = TRUE))

# --- Top job categories ---
cat("\n=== TOP CATEGORIES ===\n")
print(df %>% count(category, sort = TRUE) %>% head(15))
