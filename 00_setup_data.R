
# ==========================================
# R Data Analysis Project
# File: 00_setup_data.R
# Topic: Dataset preparation
# ==========================================

library(dplyr)

# 1. Create the original sales dataset

sales <- data.frame(
  product = c(
    "Laptop", "Phone", "Headphones", "Laptop",
    "Phone", "Headphones", "Laptop", "Phone"
  ),
  
  category = c(
    "Electronics", "Electronics", "Accessories", "Electronics",
    "Electronics", "Accessories", "Electronics", "Electronics"
  ),
  
  units_sold = c(2, 5, 8, 1, 4, 6, 3, 7),
  
  price = c(500, 300, 50, 500, 300, 50, 500, 300),
  
  region = c(
    "Addis Ababa", "Adama", "Addis Ababa", "Adama",
    "Addis Ababa", "Adama", "Addis Ababa", "Adama"
  )
)

# 2. Define illustrative cost per unit

# These are practice assumptions, not actual business costs.

sales <- sales %>%
  mutate(
    cost_per_unit = case_when(
      product == "Laptop" ~ 350,
      product == "Phone" ~ 200,
      product == "Headphones" ~ 30
    )
  )

# 3. Calculate revenue and total cost

sales <- sales %>%
  mutate(
    revenue = units_sold * price,
    total_cost = units_sold * cost_per_unit
  )

# 4. Inspect the prepared dataset

print(sales)

str(sales)
