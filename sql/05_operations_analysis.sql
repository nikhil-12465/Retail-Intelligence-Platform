
-- OPERATIONS ANALYSIS

-- 1. Order Status Distribution

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM retail_dw.FactSales
GROUP BY order_status
ORDER BY total_orders DESC;


-- 2. Average Delivery Time

SELECT
    ROUND(AVG(delivery_days),2) AS average_delivery_days
FROM retail_dw.FactSales
WHERE delivery_days IS NOT NULL;


-- 3. Delivery Time by Order Status

SELECT
    order_status,
    ROUND(AVG(delivery_days),2) AS average_delivery_days
FROM retail_dw.FactSales
WHERE delivery_days IS NOT NULL
GROUP BY order_status
ORDER BY average_delivery_days;


-- 4. Monthly Average Delivery Time

SELECT
    d.year,
    d.month,
    ROUND(AVG(f.delivery_days),2) AS average_delivery_days
FROM retail_dw.FactSales f
JOIN retail_dw.DimDate d
ON f.date_key = d.date_key
WHERE f.delivery_days IS NOT NULL
GROUP BY
    d.year,
    d.month
ORDER BY
    d.year,
    d.month;


-- 5. Average Review Score by Order Status

SELECT
    order_status,
    ROUND(AVG(review_score),2) AS average_review_score
FROM retail_dw.FactSales
GROUP BY order_status
ORDER BY average_review_score DESC;


-- 6. Freight Cost Analysis

SELECT
    ROUND(SUM(freight_value),2) AS total_freight_cost,
    ROUND(AVG(freight_value),2) AS average_freight_cost,
    ROUND(MAX(freight_value),2) AS maximum_freight_cost,
    ROUND(MIN(freight_value),2) AS minimum_freight_cost
FROM retail_dw.FactSales;


-- 7. Monthly Freight Cost Trend

SELECT
    d.year,
    d.month,
    ROUND(SUM(f.freight_value),2) AS freight_cost
FROM retail_dw.FactSales f
JOIN retail_dw.DimDate d
ON f.date_key = d.date_key
GROUP BY
    d.year,
    d.month
ORDER BY
    d.year,
    d.month;


-- 8. Review Score Distribution

SELECT
    review_score,
    COUNT(*) AS total_orders
FROM retail_dw.FactSales
GROUP BY review_score
ORDER BY review_score DESC;


-- 9. Top 10 Slowest Orders

SELECT
    order_id,
    customer_id,
    delivery_days
FROM retail_dw.FactSales
WHERE delivery_days IS NOT NULL
ORDER BY delivery_days DESC
LIMIT 10;


-- 10. Operational KPI Summary


SELECT

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(AVG(delivery_days),2) AS avg_delivery_days,

    ROUND(AVG(review_score),2) AS avg_review_score,

    ROUND(AVG(freight_value),2) AS avg_freight_cost,

    ROUND(SUM(price),2) AS total_sales

FROM retail_dw.FactSales;