
# ==========================================
# File: 02_data_manipulation.R
# Topic: Filtering, selecting, and sorting
# ==========================================

library(dplyr)

# Load prepared dataset
source("00_setup_data.R")

# 1. Sales from Addis Ababa
addis_sales <- sales %>%
  filter(region == "Addis Ababa")

print(addis_sales)

# 2. Sales where more than 3 units were sold
high_quantity_sales <- sales %>%
  filter(units_sold > 3)

print(high_quantity_sales)

# 3. Select specific columns
sales_summary <- sales %>%
  select(product, units_sold, revenue)

print(sales_summary)

# 4. Sort by highest revenue
highest_revenue_sales <- sales %>%
  arrange(desc(revenue))

print(highest_revenue_sales)

# 5. Products with prices above 100
high_price <- sales %>%
  filter(price > 100)

print(high_price)

# 6. Select and sort columns
sales_view <- sales %>%
  select(product, region, revenue) %>%
  arrange(revenue)

print(sales_view)
