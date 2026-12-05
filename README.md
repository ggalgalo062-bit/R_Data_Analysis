# R Data Analysis Project

## Overview

This repository contains practical projects developed while learning R programming, data analysis, data manipulation, statistics, and data visualization.

The projects use sample business datasets to demonstrate data analysis techniques and solve business-oriented problems.

## Objectives

- Explore and understand datasets.
- Perform data manipulation and cleaning.
- Analyze sales performance across regions and categories.
- Calculate revenue, costs, and profit.
- Evaluate business profitability using profit margins.
- Visualize analytical results.
- Extract meaningful business insights.
- Develop practical skills in statistical analysis and data science.

## Technologies and Libraries

- **R** — Statistical computing and data analysis.
- **dplyr** — Data manipulation and transformation.
- **tidyr** — Data cleaning and reshaping.
- **ggplot2** — Data visualization.
- **RStudio** — Development environment.
- **Git and GitHub** — Version control and project hosting.

## Project Structure

```text
R_Data_Analysis/
│
├── 00_setup_data.R
├── 01_sales_analysis.R
├── 02_sales_manipulation.R
├── 03_grouped_analysis.R
├── 04_profit_analysis.R
├── 05_data_cleaning.R
├── README.md
├── .gitignore
└── R_Data_Analysis.Rproj
```

## Project Sections

### 1. Data Preparation

- Dataset creation and preparation.
- Initial data exploration.
- Understanding dataset structure.

### 2. Sales Analysis

- Exploring sales records.
- Analyzing products and sales performance.
- Calculating basic descriptive statistics.

### 3. Data Manipulation

- Transforming datasets.
- Selecting, filtering, and arranging data.
- Creating new variables.

### 4. Grouped Analysis

- Grouping sales by relevant variables.
- Aggregating and comparing results.
- Analyzing regional and category performance.

### 5. Profit Analysis

- Calculating profit.
- Comparing profit across regions and categories.
- Identifying profitable business segments.

### 6. Revenue Analysis

- Calculating total revenue.
- Comparing revenue across regions and categories.

### 7. Overall Performance

- Evaluating regional performance.
- Comparing category performance.

### 8. Profit Margin Analysis

- Calculating profit margins.
- Comparing profitability across regions and categories.

### 9. Business KPIs

- Total sales.
- Total units sold.
- Total revenue.
- Total costs.
- Total profit.
- Average revenue and profit.
- Overall profit margin.

### 10. Business Data Cleaning

Implemented in `05_data_cleaning.R`.

- Inspecting raw business data.
- Identifying missing values and duplicate records.
- Standardizing inconsistent text values.
- Converting dates into appropriate data types.
- Removing incomplete records according to defined criteria.
- Joining orders with a product catalog.
- Filtering completed transactions.
- Calculating revenue, costs, profit, and profit margins.
- Performing grouped business analysis.
- Reshaping data using `pivot_longer()` and `pivot_wider()`.
- Visualizing business performance.
- Validating analytical results.

## Key R Concepts Practiced

**Data manipulation:** `select()`, `filter()`, `arrange()`, `mutate()`, `summarise()`, `group_by()`, `across()`, `distinct()`.

**Data cleaning:** `is.na()`, `drop_na()`, `replace_na()`, `trimws()`, `case_when()`.

**Data integration:** `left_join()`, `inner_join()`, `right_join()`, `full_join()`, `anti_join()`.

**Data reshaping:** `pivot_longer()`, `pivot_wider()`, `separate_wider_delim()`, `unite()`.

**Visualization:** `ggplot()`, `aes()`, `geom_col()`, `geom_point()`, `geom_histogram()`, `theme_minimal()`.

## Project 05: Expected Business Results

The sample business dataset contains 10 original orders. After removing duplicate IDs and records with missing critical information, 6 records remain, including 4 completed orders.

| Metric | Result |
|---|---:|
| Original orders | 10 |
| Cleaned orders | 6 |
| Completed orders | 4 |
| Units sold | 5 |
| Revenue | 198,000 ETB |
| Total cost | 140,000 ETB |
| Total profit | 58,000 ETB |
| Average order value | 49,500 ETB |
| Overall profit margin | 29.29% |

### Business Observation

Addis Ababa generated more total profit, while Adama achieved a higher profit margin in the sample.

The completed transactions contain only Electronics products. The Headphones transactions are pending or cancelled.

## How to Run the Project

1. Install R and RStudio.
2. Install the required packages:

```r
install.packages(c("dplyr", "tidyr", "ggplot2"))
```

3. Open `R_Data_Analysis.Rproj` in RStudio.
4. Run the scripts in numerical order.
5. Inspect the resulting tables and visualizations.

Packages only need to be installed once. Use `library()` to load them when running the scripts.

## Learning Outcomes

Through these projects, I practiced:

- R programming fundamentals.
- Data frames and data manipulation.
- Data cleaning and transformation.
- Joining and reshaping datasets.
- The dplyr pipeline and grouped operations.
- Descriptive and business-oriented analysis.
- Data visualization with ggplot2.
- Business KPI calculation.
- Data validation.
- Version control using Git and GitHub.

## Future Improvements

- Work with larger real-world datasets.
- Perform more advanced data cleaning.
- Explore statistical analysis and hypothesis testing.
- Develop interactive dashboards.
- Apply introductory machine learning techniques.
- Build practical data science projects.

---

**Project:** R Data Analysis  
**Language:** R  
**Status:** Phase 1 and Phase 2 learning projects