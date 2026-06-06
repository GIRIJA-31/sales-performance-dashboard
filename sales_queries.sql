USE sales_db;


-- ══════════════════════════════════════════════════
-- QUERY 1: Total Revenue, Cost & Profit by Region
-- Concept: GROUP BY + Aggregations
-- ══════════════════════════════════════════════════
SELECT 
    region,
    COUNT(order_id)            AS total_orders,
    SUM(quantity)              AS units_sold,
    ROUND(SUM(revenue), 2)     AS total_revenue,
    ROUND(SUM(cost), 2)        AS total_cost,
    ROUND(SUM(profit), 2)      AS total_profit,
    ROUND(SUM(profit) / 
          SUM(revenue) * 100, 1) AS profit_margin_pct
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;


-- ══════════════════════════════════════════════════
-- QUERY 2: Top 5 Best Selling Products
-- Concept: GROUP BY + ORDER BY + LIMIT
-- ══════════════════════════════════════════════════
SELECT 
    product,
    category,
    COUNT(order_id)         AS total_orders,
    SUM(quantity)           AS units_sold,
    ROUND(SUM(revenue), 2)  AS total_revenue,
    ROUND(SUM(profit), 2)   AS total_profit
FROM sales
GROUP BY product, category
ORDER BY total_revenue DESC
LIMIT 5;


-- ══════════════════════════════════════════════════
-- QUERY 3: Monthly Revenue Trend (2023 vs 2024)
-- Concept: DATE functions + GROUP BY + CASE WHEN
-- ══════════════════════════════════════════════════
SELECT 
    YEAR(order_date)                    AS year,
    MONTH(order_date)                   AS month_num,
    DATE_FORMAT(order_date, '%b')       AS month_name,
    COUNT(order_id)                     AS total_orders,
    ROUND(SUM(revenue), 2)              AS monthly_revenue,
    ROUND(SUM(profit), 2)               AS monthly_profit
FROM sales
GROUP BY YEAR(order_date), MONTH(order_date), DATE_FORMAT(order_date, '%b')
ORDER BY year, month_num;


-- ══════════════════════════════════════════════════
-- QUERY 4: Salesperson Performance Ranking
-- Concept: Window Functions — RANK()
-- ══════════════════════════════════════════════════
SELECT 
    salesperson,
    COUNT(order_id)             AS total_orders,
    ROUND(SUM(revenue), 2)      AS total_revenue,
    ROUND(SUM(profit), 2)       AS total_profit,
    ROUND(AVG(discount_pct), 1) AS avg_discount_given,
    RANK() OVER (
        ORDER BY SUM(revenue) DESC
    )                           AS revenue_rank
FROM sales
GROUP BY salesperson
ORDER BY revenue_rank;


-- ══════════════════════════════════════════════════
-- QUERY 5: Category Performance with Running Total
-- Concept: CTE + Window Functions — SUM() OVER()
-- ══════════════════════════════════════════════════
WITH category_summary AS (
    SELECT 
        category,
        ROUND(SUM(revenue), 2)  AS total_revenue,
        ROUND(SUM(profit), 2)   AS total_profit,
        COUNT(order_id)         AS total_orders
    FROM sales
    GROUP BY category
)
SELECT 
    category,
    total_revenue,
    total_profit,
    total_orders,
    ROUND(total_revenue * 100.0 / SUM(total_revenue) 
          OVER(), 1)            AS revenue_share_pct,
    ROUND(SUM(total_revenue) 
          OVER (ORDER BY total_revenue DESC), 2) AS running_total
FROM category_summary
ORDER BY total_revenue DESC;


-- ══════════════════════════════════════════════════
-- QUERY 6: High Value Orders with Discount Analysis
-- Concept: CTE + CASE WHEN + Filtering
-- ══════════════════════════════════════════════════
WITH order_segments AS (
    SELECT 
        order_id,
        order_date,
        region,
        product,
        salesperson,
        revenue,
        discount_pct,
        profit,
        CASE 
            WHEN revenue >= 50000  THEN 'High Value'
            WHEN revenue >= 10000  THEN 'Mid Value'
            ELSE                        'Low Value'
        END AS order_segment,
        CASE
            WHEN discount_pct = 0   THEN 'No Discount'
            WHEN discount_pct <= 10 THEN 'Low Discount'
            ELSE                         'High Discount'
        END AS discount_category
    FROM sales
)
SELECT 
    order_segment,
    discount_category,
    COUNT(*)                    AS total_orders,
    ROUND(SUM(revenue), 2)      AS total_revenue,
    ROUND(AVG(profit), 2)       AS avg_profit,
    ROUND(SUM(profit) / 
          SUM(revenue) * 100, 1) AS profit_margin_pct
FROM order_segments
GROUP BY order_segment, discount_category

ORDER BY order_segment, discount_category;

USE sales_db;

-- Export main clean data for Power BI
SELECT 
    order_id,
    order_date,
    YEAR(order_date)              AS year,
    MONTH(order_date)             AS month_num,
    DATE_FORMAT(order_date,'%b')  AS month_name,
    QUARTER(order_date)           AS quarter,
    region,
    category,
    product,
    salesperson,
    quantity,
    unit_price,
    discount_pct,
    revenue,
    cost,
    profit,
    ROUND(profit/revenue*100, 1)  AS profit_margin_pct,
    CASE 
        WHEN revenue >= 50000 THEN 'High Value'
        WHEN revenue >= 10000 THEN 'Mid Value'
        ELSE 'Low Value'
    END AS order_segment
FROM sales
ORDER BY order_date;