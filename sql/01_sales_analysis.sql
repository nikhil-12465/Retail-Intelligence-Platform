-- total Revenue
SELECT
    ROUND(SUM(price), 2) AS total_revenue
FROM retail_dw.FactSales;

-- total Orders

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM retail_dw.FactSales;


-- total customers

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM retail_dw.FactSales;

-- Average Order Value

SELECT
    ROUND(
        SUM(price) /
        COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM retail_dw.FactSales;

-- Monthly revenue 

SELECT

    d.year,
    d.month,

    ROUND(SUM(f.price),2) AS revenue

FROM retail_dw.FactSales f

JOIN retail_dw.DimDate d
ON f.date_key = d.date_key

GROUP BY
    d.year,
    d.month

ORDER BY
    d.year,
    d.month;

-- monthly order count

SELECT

    d.year,
    d.month,

    COUNT(DISTINCT f.order_id) AS total_orders

FROM retail_dw.FactSales f

JOIN retail_dw.DimDate d
ON f.date_key = d.date_key

GROUP BY
    d.year,
    d.month

ORDER BY
    d.year,
    d.month;


-- revenue by order status

SELECT
order_status,
ROUND(SUM(price),2) AS revenue,
COUNT(DISTINCT order_id) AS total_orders

FROM retail_dw.FactSales
GROUP BY order_status
ORDER BY revenue DESC;


-- avg dilevery time

SELECT

ROUND(AVG(delivery_days),2) AS average_delivery_days

FROM retail_dw.FactSales;

--freight analysis

SELECT

ROUND(SUM(freight_value),2) AS total_freight,

ROUND(AVG(freight_value),2) AS average_freight

FROM retail_dw.FactSales;


-- monthly revenue growth 

WITH monthly_sales AS (
SELECT
d.year,
d.month,
SUM(f.price) revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimDate d
ON f.date_key=d.date_key
GROUP BY
d.year,
d.month
)
SELECT
year,
month,
revenue,
ROUND(
(revenue-LAG(revenue) OVER(ORDER BY year,month))
/
LAG(revenue) OVER(ORDER BY year,month)
*100
,2)
AS growth_percentage
FROM monthly_sales;