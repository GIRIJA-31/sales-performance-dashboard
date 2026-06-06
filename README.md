# 📊 Sales Performance Dashboard

## Overview
End-to-end sales analytics project analyzing ₹19.15 Crore revenue 
across 5,000 orders, 4 regions, 5 product categories, and 8 salespeople 
over 2 years (2023–2024).

## Tech Stack
- **Data Generation:** Python (Pandas, NumPy)
- **Database:** MySQL (sales_db)
- **SQL:** 6 queries — GROUP BY, CTEs, Window Functions, RANK()
- **Visualization:** Power BI Desktop (DAX measures, slicers)

## Key Insights
| Metric | Value |
|---|---|
| Total Revenue | ₹19.15 Crore |
| Total Profit | ₹6.74 Crore |
| Profit Margin | 35.23% |
| Total Orders | 5,000 |
| Top Region | West |
| Top Category | Electronics (60.54%) |

## SQL Concepts Demonstrated
- GROUP BY + Aggregations (Revenue by Region)
- DATE functions (Monthly trend analysis)
- Window Functions — RANK() (Salesperson leaderboard)
- CTEs — WITH clause (Category running totals)
- CASE WHEN (Order segmentation)

## Power BI Features
- DAX measures (Total Revenue, Profit Margin %)
- Interactive slicers (Year filter)
- Cross-filter between visuals
- Line chart, Bar chart, Donut chart, KPI cards

## Files
- `generate_sales_data.py` — Generates 5000 realistic sales records
- `sales_queries.sql` — 6 analytical SQL queries
- `sales_data.csv` — Raw generated data
- `sales_powerbi.csv` — Enriched data for Power BI
- `Sales_Dashboard.pbix` — Power BI dashboard file