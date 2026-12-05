
# ==========================================
# File: 03_grouped_analysis.R
# Topic: Grouping and summarizing sales
# ==========================================

library(dplyr)

# Load prepared dataset
source("00_setup_data.R")

# 1. Total revenue by product
product_summary <- sales %>%
  group_by(product) %>%
  summarise(
    total_revenue = sum(revenue),
    total_units = sum(units_sold),
    .groups = "drop"
  )

print(product_summary)

# 2. Rank products by revenue
product_ranking <- product_summary %>%
  arrange(desc(total_revenue))

print(product_ranking)

# 3. Total revenue by region
region_summary <- sales %>%
  group_by(region) %>%
  summarise(
    total_revenue = sum(revenue),
    total_units = sum(units_sold),
    .groups = "drop"
  )

print(region_summary)
