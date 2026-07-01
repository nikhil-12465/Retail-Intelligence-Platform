
-- RETAIL INTELLIGENCE PLATFORM
-- SELLER ANALYSIS


-- 1. Total Sellers

SELECT
    COUNT(DISTINCT seller_id) AS total_sellers
FROM retail_dw.DimSeller;


-- 2. Top 10 Sellers by Revenue

SELECT
    s.seller_id,
    s.seller_state,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY
    s.seller_id,
    s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;


-- 3. Top 10 Sellers by Orders

SELECT
    s.seller_id,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY total_orders DESC
LIMIT 10;


-- 4. Revenue by Seller State

SELECT
    s.seller_state,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC;


-- 5. Average Review Score by Seller

SELECT
    s.seller_id,
    ROUND(AVG(f.review_score),2) AS average_review_score
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY average_review_score DESC;


-- 6. Average Delivery Days by Seller

SELECT
    s.seller_id,
    ROUND(AVG(f.delivery_days),2) AS average_delivery_days
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY average_delivery_days ASC;


-- 7. Seller Revenue Ranking

SELECT
    s.seller_id,
    ROUND(SUM(f.price),2) AS revenue,
    RANK() OVER(ORDER BY SUM(f.price) DESC) AS seller_rank
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_id;


-- 8. Seller Revenue Contribution (%)

SELECT
    s.seller_state,
    ROUND(SUM(f.price),2) AS revenue,
    ROUND(
        100 * SUM(f.price) / SUM(SUM(f.price)) OVER(),
        2
    ) AS contribution_percentage
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY revenue DESC;


-- 9. Top Sellers by Products Sold

SELECT
    s.seller_id,
    COUNT(f.order_item_id) AS products_sold
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY products_sold DESC
LIMIT 10;


-- 10. Seller Performance Summary

SELECT
    s.seller_id,
    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(f.order_item_id) AS products_sold,
    ROUND(SUM(f.price),2) AS revenue,
    ROUND(AVG(f.review_score),2) AS avg_review,
    ROUND(AVG(f.delivery_days),2) AS avg_delivery_days
FROM retail_dw.FactSales f
JOIN retail_dw.DimSeller s
ON f.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY revenue DESC;