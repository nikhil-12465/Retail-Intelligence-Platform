
-- RETAIL INTELLIGENCE PLATFORM
-- PAYMENT ANALYSIS


-- 1. Payment Method Distribution

SELECT
    p.payment_type,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM retail_dw.FactSales f
JOIN retail_dw.DimPayment p
ON f.payment_key = p.payment_key
GROUP BY p.payment_type
ORDER BY total_orders DESC;


-- 2. Revenue by Payment Method

SELECT
    p.payment_type,
    ROUND(SUM(f.payment_value),2) AS total_revenue
FROM retail_dw.FactSales f
JOIN retail_dw.DimPayment p
ON f.payment_key = p.payment_key
GROUP BY p.payment_type
ORDER BY total_revenue DESC;


-- 3. Average Payment Value by Payment Method

SELECT
    p.payment_type,
    ROUND(AVG(f.payment_value),2) AS average_payment
FROM retail_dw.FactSales f
JOIN retail_dw.DimPayment p
ON f.payment_key = p.payment_key
GROUP BY p.payment_type
ORDER BY average_payment DESC;


-- 4. Installment Analysis

SELECT
    p.payment_installments,
    COUNT(*) AS total_transactions,
    ROUND(SUM(f.payment_value),2) AS total_payment
FROM retail_dw.FactSales f
JOIN retail_dw.DimPayment p
ON f.payment_key = p.payment_key
GROUP BY p.payment_installments
ORDER BY p.payment_installments;


-- 5. Average Installments by Payment Type

SELECT
    p.payment_type,
    ROUND(AVG(p.payment_installments),2) AS avg_installments
FROM retail_dw.FactSales f
JOIN retail_dw.DimPayment p
ON f.payment_key = p.payment_key
GROUP BY p.payment_type
ORDER BY avg_installments DESC;


-- 6. Monthly Payment Trend

SELECT
    d.year,
    d.month,
    ROUND(SUM(f.payment_value),2) AS monthly_payment
FROM retail_dw.FactSales f
JOIN retail_dw.DimDate d
ON f.date_key = d.date_key
GROUP BY
    d.year,
    d.month
ORDER BY
    d.year,
    d.month;


-- 7. Payment Method Revenue Contribution

SELECT
    p.payment_type,
    ROUND(SUM(f.payment_value),2) AS revenue,
    ROUND(
        100 * SUM(f.payment_value) /
        SUM(SUM(f.payment_value)) OVER(),
        2
    ) AS contribution_percentage
FROM retail_dw.FactSales f
JOIN retail_dw.DimPayment p
ON f.payment_key = p.payment_key
GROUP BY p.payment_type
ORDER BY revenue DESC;


-- 8. Payment Summary KPI

SELECT

    COUNT(*) AS total_transactions,

    ROUND(SUM(payment_value),2) AS total_payment,

    ROUND(AVG(payment_value),2) AS average_payment,

    ROUND(MAX(payment_value),2) AS maximum_payment,

    ROUND(MIN(payment_value),2) AS minimum_payment

FROM retail_dw.FactSales;