
# ==========================================
# Project: Business Data Cleaning
# File: 05_data_cleaning.R
# Purpose: Clean, transform, analyze and visualize business data
# ==========================================


# 1. Load required packages
library(dplyr)
library(tidyr)
library(ggplot2)


# ==========================================
# 2. CREATE RAW DATA
# ==========================================

raw_orders <- data.frame(
  order_id = c(
    1001, 1002, 1003, 1004, 1004,
    1005, 1006, 1007, 1008, 1009
  ),
  
  customer = c(
    " Sara ", "Abdi", "Marta", "Dawit", "Dawit",
    "Sara", "Abdi", NA, "Marta", "Dawit"
  ),
  
  region = c(
    "addis ababa", "Adama", "ADDIS ABABA",
    "Adama", "Adama", " Addis Ababa ",
    "ADAMA", "Adama", NA, "Addis Ababa"
  ),
  
  product = c(
    "Laptop", "Phone", "Headphones",
    "Laptop", "Laptop", "Phone",
    "Headphones", "Laptop", "Phone", "Laptop"
  ),
  
  quantity = c(
    2, 1, 3, 1, 1, NA, 2, 1, 2, 1
  ),
  
  unit_price = c(
    45000, 18000, 2500, 45000, 45000,
    18000, 2500, 45000, 18000, 45000
  ),
  
  order_date = c(
    "2026-01-05", "2026-01-06", "2026-01-07",
    "2026-01-08", "2026-01-08", "2026-01-09",
    "2026-01-10", "2026-01-11", "2026-01-12",
    "2026-01-13"
  ),
  
  status = c(
    "Completed", "completed", "Pending",
    "Completed", "Completed", "Completed",
    "Cancelled", "Completed", "Pending",
    "Completed"
  ),
  
  stringsAsFactors = FALSE
)


# Product catalog
product_catalog <- data.frame(
  product = c("Laptop", "Phone", "Headphones"),
  category = c("Electronics", "Electronics", "Accessories"),
  unit_cost = c(32000, 12000, 1500)
)


print(raw_orders)
print(product_catalog)


# ==========================================
# 3. DATA PROFILING
# ==========================================

# Dataset structure
str(raw_orders)

# Number of rows and columns
dim(raw_orders)

# Column names
names(raw_orders)

# Missing values in every column
missing_values <- raw_orders %>%
  summarise(
    across(everything(), ~ sum(is.na(.)))
  )

print(missing_values)

# Number of duplicated order IDs
sum(duplicated(raw_orders$order_id))


# ==========================================
# 4. DATA CLEANING
# ==========================================

orders_clean <- raw_orders %>%
  
  # Remove unnecessary spaces
  mutate(
    customer = trimws(customer)
  ) %>%
  
  # Standardize region names
  mutate(
    region = case_when(
      tolower(trimws(region)) == "addis ababa" ~ "Addis Ababa",
      tolower(trimws(region)) == "adama" ~ "Adama",
      TRUE ~ NA_character_
    )
  ) %>%
  
  # Standardize order status
  mutate(
    status = case_when(
      tolower(trimws(status)) == "completed" ~ "Completed",
      tolower(trimws(status)) == "pending" ~ "Pending",
      tolower(trimws(status)) == "cancelled" ~ "Cancelled",
      TRUE ~ NA_character_
    )
  ) %>%
  
  # Convert dates into Date format
  mutate(
    order_date = as.Date(order_date)
  ) %>%
  
  # Remove duplicate order IDs
  distinct(order_id, .keep_all = TRUE) %>%
  
  # Remove records missing critical information
  drop_na(customer, region, quantity)


print(orders_clean)


# ==========================================
# 5. JOIN PRODUCT CATALOG
# ==========================================

orders_clean <- orders_clean %>%
  left_join(
    product_catalog,
    by = "product"
  )


print(orders_clean)


# Check for products without matching catalog records
unmatched_products <- orders_clean %>%
  anti_join(
    product_catalog,
    by = "product"
  )

print(unmatched_products)


# ==========================================
# 6. FILTER COMPLETED ORDERS
# ==========================================

completed_orders <- orders_clean %>%
  filter(status == "Completed")


# Calculate financial values
completed_orders <- completed_orders %>%
  mutate(
    revenue = quantity * unit_price,
    total_cost = quantity * unit_cost,
    profit = revenue - total_cost
  )


print(completed_orders)


# ==========================================
# 7. GROUPED BUSINESS ANALYSIS
# ==========================================

regional_analysis <- completed_orders %>%
  group_by(region, category) %>%
  summarise(
    total_revenue = sum(revenue),
    total_cost = sum(total_cost),
    total_profit = sum(profit),
    .groups = "drop"
  ) %>%
  
  mutate(
    profit_margin = if_else(
      total_revenue > 0,
      total_profit / total_revenue * 100,
      NA_real_
    )
  ) %>%
  
  arrange(desc(total_profit))


print(regional_analysis)


# ==========================================
# 8. RESHAPING DATA: WIDE AND LONG
# ==========================================

# Convert financial columns into long format
financial_long <- regional_analysis %>%
  pivot_longer(
    cols = c(
      total_revenue,
      total_cost,
      total_profit
    ),
    names_to = "financial_metric",
    values_to = "amount"
  )


print(financial_long)


# Convert long format back into wide format
financial_wide <- financial_long %>%
  pivot_wider(
    names_from = financial_metric,
    values_from = amount
  )


print(financial_wide)


# ==========================================
# 9. DATA VISUALIZATION
# ==========================================

profit_plot <- ggplot(
  regional_analysis,
  aes(
    x = region,
    y = total_profit,
    fill = category
  )
) +
  geom_col(position = "dodge") +
  labs(
    title = "Profit by Region and Category",
    x = "Region",
    y = "Total Profit (ETB)",
    fill = "Category"
  ) +
  theme_minimal()


print(profit_plot)


# ==========================================
# 10. FINAL DATA VALIDATION
# ==========================================

cat("\nTotal raw orders:", nrow(raw_orders))
cat("\nCleaned orders:", nrow(orders_clean))
cat("\nCompleted orders:", nrow(completed_orders))
cat("\nUnmatched products:", nrow(unmatched_products), "\n")



# ==========================================
# 11. OVERALL BUSINESS PERFORMANCE KPIs
# ==========================================

business_kpis <- completed_orders %>%
  summarise(
    total_orders = n(),
    total_units = sum(quantity),
    total_revenue = sum(revenue),
    total_cost = sum(total_cost),
    total_profit = sum(profit),
    average_order_value = mean(revenue),
    overall_profit_margin =
      total_profit / total_revenue * 100
  )

print(business_kpis)


# ==========================================
# 12. FINAL PROJECT VALIDATION
# ==========================================

stopifnot(
  nrow(raw_orders) == 10,
  nrow(orders_clean) == 6,
  nrow(completed_orders) == 4,
  nrow(unmatched_products) == 0,
  sum(completed_orders$revenue) == 198000,
  sum(completed_orders$profit) == 58000
)

cat("\n====================================")
cat("\nPROJECT VALIDATION SUCCESSFUL")
cat("\n====================================\n")
