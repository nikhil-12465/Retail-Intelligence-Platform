
-- RETAIL INTELLIGENCE PLATFORM
-- CUSTOMER ANALYSIS

-- 1. Total Customers

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM retail_dw.FactSales;


-- 2. Customers by State

SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_id) AS total_customers
FROM retail_dw.DimCustomer c
GROUP BY c.customer_state
ORDER BY total_customers DESC;


-- 3. Customers by City

SELECT
    c.customer_city,
    COUNT(DISTINCT c.customer_id) AS total_customers
FROM retail_dw.DimCustomer c
GROUP BY c.customer_city
ORDER BY total_customers DESC
LIMIT 20;


-- 4. Top 10 Customers by Revenue

SELECT
    f.customer_id,
    ROUND(SUM(f.price),2) AS total_revenue
FROM retail_dw.FactSales f
GROUP BY f.customer_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 5. Average Revenue per Customer

SELECT
    ROUND(
        SUM(price) /
        COUNT(DISTINCT customer_id),
        2
    ) AS avg_customer_revenue
FROM retail_dw.FactSales;


-- 6. Repeat Customers

SELECT
    COUNT(*) AS repeat_customers
FROM
(
    SELECT
        customer_id
    FROM retail_dw.FactSales
    GROUP BY customer_id
    HAVING COUNT(DISTINCT order_id) > 1
);


-- 7. One-Time Customers

SELECT
    COUNT(*) AS one_time_customers
FROM
(
    SELECT
        customer_id
    FROM retail_dw.FactSales
    GROUP BY customer_id
    HAVING COUNT(DISTINCT order_id) = 1
);


-- 8. Top 10 Customer States by Revenue

SELECT

    c.customer_state,

    ROUND(SUM(f.price),2) AS revenue

FROM retail_dw.FactSales f

JOIN retail_dw.DimCustomer c
ON f.customer_id = c.customer_id

GROUP BY
    c.customer_state

ORDER BY revenue DESC
LIMIT 10;


-- 9. Customer Lifetime Value (CLV)

SELECT

    customer_id,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(SUM(price),2) AS lifetime_value

FROM retail_dw.FactSales

GROUP BY customer_id

ORDER BY lifetime_value DESC;


-- 10. Average Orders per Customer

SELECT

ROUND(

AVG(total_orders)

,2)

AS avg_orders_per_customer

FROM

(

SELECT

customer_id,

COUNT(DISTINCT order_id) AS total_orders

FROM retail_dw.FactSales

GROUP BY customer_id

);


-- 11. Monthly New Customers

WITH first_purchase AS (

SELECT

customer_id,

MIN(date_key) AS first_purchase_date

FROM retail_dw.FactSales

GROUP BY customer_id

)

SELECT

d.year,

d.month,

COUNT(*) AS new_customers

FROM first_purchase fp

JOIN retail_dw.DimDate d
ON fp.first_purchase_date = d.date_key

GROUP BY
d.year,
d.month

ORDER BY
d.year,
d.month;


-- 12. Top 20 Customers by Orders

SELECT

customer_id,

COUNT(DISTINCT order_id) AS total_orders,

ROUND(SUM(price),2) AS revenue

FROM retail_dw.FactSales

GROUP BY customer_id

ORDER BY total_orders DESC,revenue DESC

LIMIT 20;


-- 13. Customer Revenue Ranking

SELECT

customer_id,

ROUND(SUM(price),2) AS revenue,

RANK() OVER
(
ORDER BY SUM(price) DESC
)

AS customer_rank

FROM retail_dw.FactSales

GROUP BY customer_id;


-- 14. Revenue Contribution by Customer State

SELECT

c.customer_state,

ROUND(SUM(f.price),2) AS revenue,

ROUND(

100*SUM(f.price)/SUM(SUM(f.price)) OVER()

,2)

AS contribution_percentage

FROM retail_dw.FactSales f

JOIN retail_dw.DimCustomer c
ON f.customer_id=c.customer_id

GROUP BY c.customer_state

ORDER BY revenue DESC;


-- 15. Average Review Score by Customer State

SELECT

c.customer_state,

ROUND(AVG(f.review_score),2) AS average_review

FROM retail_dw.FactSales f

JOIN retail_dw.DimCustomer c
ON f.customer_id=c.customer_id

GROUP BY c.customer_state

ORDER BY average_review DESC;