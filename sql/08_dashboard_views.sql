-- ==========================================================
-- RETAIL INTELLIGENCE PLATFORM
-- DASHBOARD VIEWS
-- Database : Google BigQuery  -- needed when their is large databases :
-- ==========================================================

-- 1. Sales Summary View

CREATE OR REPLACE VIEW retail_dw.vw_sales_summary AS

SELECT

    d.year,
    d.month,
    d.month_name,

    COUNT(DISTINCT f.order_id) AS total_orders,
    COUNT(DISTINCT f.customer_id) AS total_customers,

    ROUND(SUM(f.price),2) AS total_revenue,
    ROUND(AVG(f.price),2) AS average_order_value,
    ROUND(SUM(f.freight_value),2) AS total_freight

FROM retail_dw.FactSales f

JOIN retail_dw.DimDate d
ON f.date_key=d.date_key

GROUP BY
d.year,
d.month,
d.month_name;



-- 2. Customer Summary View

CREATE OR REPLACE VIEW retail_dw.vw_customer_summary AS

SELECT

    c.customer_state,

    COUNT(DISTINCT f.customer_id) AS total_customers,
    COUNT(DISTINCT f.order_id) AS total_orders,

    ROUND(SUM(f.price),2) AS revenue,
    ROUND(AVG(f.review_score),2) AS average_review

FROM retail_dw.FactSales f

JOIN retail_dw.DimCustomer c
ON f.customer_id=c.customer_id

GROUP BY
c.customer_state;



-- 3. Product Performance View

CREATE OR REPLACE VIEW retail_dw.vw_product_performance AS

SELECT

    p.product_category_name,

    COUNT(f.order_item_id) AS products_sold,

    ROUND(SUM(f.price),2) AS revenue,

    ROUND(AVG(f.review_score),2) AS average_review

FROM retail_dw.FactSales f

JOIN retail_dw.DimProduct p
ON f.product_id=p.product_id

GROUP BY
p.product_category_name;



-- 4. Seller Performance View

CREATE OR REPLACE VIEW retail_dw.vw_seller_performance AS

SELECT

    s.seller_id,
    s.seller_state,

    COUNT(DISTINCT f.order_id) AS total_orders,

    ROUND(SUM(f.price),2) AS revenue,

    ROUND(AVG(f.review_score),2) AS average_review,

    ROUND(AVG(f.delivery_days),2) AS average_delivery_days

FROM retail_dw.FactSales f

JOIN retail_dw.DimSeller s
ON f.seller_id=s.seller_id

GROUP BY
s.seller_id,
s.seller_state;



-- 5. Operations Summary View

CREATE OR REPLACE VIEW retail_dw.vw_operations_summary AS

SELECT

    order_status,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(AVG(delivery_days),2) AS average_delivery_days,

    ROUND(AVG(review_score),2) AS average_review,

    ROUND(AVG(freight_value),2) AS average_freight

FROM retail_dw.FactSales

GROUP BY
order_status;



-- 6. Payment Summary View

CREATE OR REPLACE VIEW retail_dw.vw_payment_summary AS

SELECT

    p.payment_type,

    COUNT(*) AS total_transactions,

    ROUND(SUM(f.payment_value),2) AS total_payment,

    ROUND(AVG(f.payment_value),2) AS average_payment

FROM retail_dw.FactSales f

JOIN retail_dw.DimPayment p
ON f.payment_key=p.payment_key

GROUP BY
p.payment_type;



-- 7. Geographical Summary View

CREATE OR REPLACE VIEW retail_dw.vw_geographical_summary AS

SELECT

    c.customer_state,

    COUNT(DISTINCT f.order_id) AS total_orders,

    ROUND(SUM(f.price),2) AS revenue,

    ROUND(AVG(f.review_score),2) AS average_review,

    ROUND(AVG(f.delivery_days),2) AS average_delivery_days

FROM retail_dw.FactSales f

JOIN retail_dw.DimCustomer c
ON f.customer_id=c.customer_id

GROUP BY
c.customer_state;