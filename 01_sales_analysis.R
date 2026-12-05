
# ==========================================
# File: 01_sales_analysis.R
# Topic: Basic sales analysis
# ==========================================

# Load prepared dataset
source("00_setup_data.R")

# 1. Display the sales dataset
print(sales)

# 2. Inspect dataset structure
str(sales)

# 3. Calculate total revenue
total_revenue <- sum(sales$revenue)

print(total_revenue)

# 4. Calculate total units sold
total_units <- sum(sales$units_sold)

print(total_units)

# 5. Calculate average selling price
average_price <- mean(sales$price)

print(average_price)
