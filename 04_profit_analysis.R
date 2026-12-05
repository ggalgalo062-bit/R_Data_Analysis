
# ==========================================
# File: 04_profit_analysis.R
# Topic: Business profit analysis
# ==========================================

library(dplyr)
library(ggplot2)

# Load prepared dataset
source("00_setup_data.R")

# 1. Calculate profit
sales <- sales %>%
  mutate(
    profit = revenue - total_cost
  )

# 2. Profit by region and category
profit_by_region_category <- sales %>%
  group_by(region, category) %>%
  summarise(
    total_profit = sum(profit, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_profit))

print(profit_by_region_category)

# 3. Visualize profit
ggplot(
  profit_by_region_category,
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
    y = "Total Profit",
    fill = "Category"
  ) +
  theme_minimal()


# 4. Revenue by region and category

revenue_by_region_category <- sales %>%
  group_by(region, category) %>%
  summarise(
    total_revenue = sum(revenue, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_revenue))

print(revenue_by_region_category)


# 5. Visualize revenue by region and category

ggplot(
  revenue_by_region_category,
  aes(
    x = region,
    y = total_revenue,
    fill = category
  )
) +
  geom_col(position = "dodge") +
  labs(
    title = "Revenue by Region and Category",
    x = "Region",
    y = "Total Revenue",
    fill = "Category"
  ) +
  theme_minimal()

# ==========================================
# 6. Overall Performance Analysis
# ==========================================

# A. Performance by region

performance_by_region <- sales %>%
  group_by(region) %>%
  summarise(
    total_revenue = sum(revenue, na.rm = TRUE),
    total_profit = sum(profit, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_profit))

print(performance_by_region)


# B. Performance by category

performance_by_category <- sales %>%
  group_by(category) %>%
  summarise(
    total_revenue = sum(revenue, na.rm = TRUE),
    total_profit = sum(profit, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_profit))

print(performance_by_category)


# ==========================================
# 7. Business Findings
# ==========================================

# 1. Electronics is the strongest category in
#    both revenue and profit.

# 2. Adama performs better overall than
#    Addis Ababa in this dataset.

# 3. Accessories performs better in
#    Addis Ababa than in Adama.

# 4. Adama Electronics generates the highest
#    revenue and profit.

# 5. The business should investigate product
#    demand, operating costs, and regional
#    differences before making decisions.



# ==========================================
# 8. Profit Margin Analysis
# ==========================================

profit_margin_analysis <- sales %>%
  group_by(region, category) %>%
  summarise(
    total_revenue = sum(revenue, na.rm = TRUE),
    total_profit = sum(profit, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(
    profit_margin = if_else(
      total_revenue > 0,
      (total_profit / total_revenue) * 100,
      NA_real_
    )
  ) %>%
  arrange(desc(profit_margin))

print(profit_margin_analysis)


# Visualize profit margin

ggplot(
  profit_margin_analysis,
  aes(
    x = region,
    y = profit_margin,
    fill = category
  )
) +
  geom_col(position = "dodge") +
  labs(
    title = "Profit Margin by Region and Category",
    x = "Region",
    y = "Profit Margin (%)",
    fill = "Category"
  ) +
  theme_minimal()



# ==========================================
# 9. Overall Business KPIs
# ==========================================

business_kpis <- sales %>%
  summarise(
    total_sales = n(),
    total_units_sold = sum(units_sold, na.rm = TRUE),
    total_revenue = sum(revenue, na.rm = TRUE),
    total_cost = sum(total_cost, na.rm = TRUE),
    total_profit = sum(profit, na.rm = TRUE),
    average_revenue = mean(revenue, na.rm = TRUE),
    average_profit = mean(profit, na.rm = TRUE),
    overall_profit_margin = if_else(
      sum(revenue, na.rm = TRUE) > 0,
      sum(profit, na.rm = TRUE) /
        sum(revenue, na.rm = TRUE) * 100,
      NA_real_
    )
  )

print(business_kpis)

