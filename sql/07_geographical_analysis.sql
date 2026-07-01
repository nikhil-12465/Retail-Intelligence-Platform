
-- RETAIL INTELLIGENCE PLATFORM
-- GEOGRAPHICAL ANALYSIS


-- 1. Revenue by Customer State

SELECT
    c.customer_state,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;


-- 2. Revenue by Seller State

SELECT
    s.seller_state,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC;


-- 3. Top 10 Customer Cities by Revenue

SELECT
    c.customer_city,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_city
ORDER BY total_revenue DESC
LIMIT 10;


-- 4. Top 10 Seller Cities by Revenue

SELECT
    s.seller_city,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_city
ORDER BY total_revenue DESC
LIMIT 10;


-- 5. Orders by Customer State

SELECT
    c.customer_state,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM retail_dw.FactSales f
JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;


-- 6. Customers by State

SELECT
    customer_state,
    COUNT(customer_id) AS total_customers
FROM retail_dw.DimCustomer
GROUP BY customer_state
ORDER BY total_customers DESC;


-- 7. Sellers by State

SELECT
    seller_state,
    COUNT(seller_id) AS total_sellers
FROM retail_dw.DimSeller
GROUP BY seller_state
ORDER BY total_sellers DESC;


-- 8. Average Delivery Time by Customer State

SELECT
    c.customer_state,
    ROUND(AVG(f.delivery_days),2) AS average_delivery_days
FROM retail_dw.FactSales f
JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id
WHERE f.delivery_days IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days;


-- 9. Average Review Score by Customer State

SELECT
    c.customer_state,
    ROUND(AVG(f.review_score),2) AS average_review_score
FROM retail_dw.FactSales f
JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY average_review_score DESC;


-- 10. Regional Performance Summary

SELECT
    c.customer_state,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(SUM(f.price),2) AS revenue,
    ROUND(AVG(f.review_score),2) AS avg_review_score,
    ROUND(AVG(f.delivery_days),2) AS avg_delivery_days
FROM retail_dw.FactSales f
JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY revenue DESC;