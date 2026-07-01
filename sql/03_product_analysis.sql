
-- RETAIL INTELLIGENCE PLATFORM
-- PRODUCT ANALYSIS

-- 1. Total Products

SELECT
    COUNT(DISTINCT product_id) AS total_products
FROM retail_dw.DimProduct;


-- 2. Top 10 Products by Revenue

SELECT
    p.product_id,
    p.product_category_name,
    ROUND(SUM(f.price),2) AS revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY revenue DESC
LIMIT 10;


-- 3. Bottom 10 Products by Revenue

SELECT
    p.product_id,
    p.product_category_name,
    ROUND(SUM(f.price),2) AS revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY revenue ASC
LIMIT 10;


-- 4. Revenue by Product Category

SELECT
    p.product_category_name,
    ROUND(SUM(f.price),2) AS revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;


-- 5. Top Categories by Orders

SELECT
    p.product_category_name,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC;


-- 6. Average Review Score by Category

SELECT
    p.product_category_name,
    ROUND(AVG(f.review_score),2) AS average_review
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_review DESC;


-- 7. Average Product Price by Category

SELECT
    p.product_category_name,
    ROUND(AVG(f.price),2) AS average_price
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_price DESC;


-- 8. Product Revenue Ranking

SELECT
    p.product_id,
    p.product_category_name,
    ROUND(SUM(f.price),2) AS revenue,
    RANK() OVER(ORDER BY SUM(f.price) DESC) AS product_rank
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name;


-- 9. Category Revenue Contribution (%)

SELECT
    p.product_category_name,
    ROUND(SUM(f.price),2) AS revenue,
    ROUND(
        100 * SUM(f.price) / SUM(SUM(f.price)) OVER(),
        2
    ) AS contribution_percentage
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;


-- 10. Top 10 Products by Order Count

SELECT
    p.product_id,
    p.product_category_name,
    COUNT(f.order_item_id) AS total_items_sold
FROM retail_dw.FactSales f
JOIN retail_dw.DimProduct p
ON f.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 10;