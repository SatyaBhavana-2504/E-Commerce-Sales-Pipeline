-- =============================================================
-- E-Commerce Sales Pipeline — Gold Layer SQL Queries
-- Run these in Microsoft Fabric SQL Analytics Endpoint
-- =============================================================

-- 1. Overall Sales Summary
SELECT
    COUNT(DISTINCT order_id)          AS total_orders,
    COUNT(DISTINCT customer_id)       AS unique_customers,
    ROUND(SUM(total_revenue), 2)      AS overall_revenue,
    ROUND(AVG(avg_order_value), 2)    AS avg_order_value
FROM gold_monthly_revenue;


-- 2. Monthly Revenue Trend (2023)
SELECT
    month,
    month_name,
    total_revenue,
    total_orders,
    avg_order_value,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month))
        / NULLIF(LAG(total_revenue) OVER (ORDER BY month), 0) * 100,
    2) AS mom_growth_pct
FROM gold_monthly_revenue
WHERE year = 2023
ORDER BY month;


-- 3. Top 10 Products by Revenue
SELECT
    product_name,
    category,
    total_revenue,
    total_units_sold,
    order_count
FROM gold_top_products
ORDER BY total_revenue DESC
LIMIT 10;


-- 4. Revenue by Category with Share %
SELECT
    category,
    total_revenue,
    total_orders,
    ROUND(
        total_revenue * 100.0 / SUM(total_revenue) OVER (),
    2) AS revenue_share_pct
FROM gold_category_revenue
ORDER BY total_revenue DESC;


-- 5. Top 10 Customers by Lifetime Value
SELECT
    customer_name,
    city,
    total_orders,
    lifetime_value,
    avg_order_value,
    customer_segment
FROM gold_customer_summary
ORDER BY lifetime_value DESC
LIMIT 10;


-- 6. Customer Segment Breakdown
SELECT
    customer_segment,
    COUNT(*)                             AS customer_count,
    ROUND(SUM(lifetime_value), 2)        AS segment_revenue,
    ROUND(AVG(lifetime_value), 2)        AS avg_lifetime_value
FROM gold_customer_summary
GROUP BY customer_segment
ORDER BY segment_revenue DESC;


-- 7. City-wise Revenue
SELECT
    city,
    COUNT(DISTINCT customer_id)    AS customers,
    ROUND(SUM(lifetime_value), 2)  AS total_revenue
FROM gold_customer_summary
GROUP BY city
ORDER BY total_revenue DESC;
