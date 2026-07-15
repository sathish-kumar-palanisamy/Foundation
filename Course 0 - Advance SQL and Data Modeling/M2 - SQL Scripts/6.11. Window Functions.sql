# 6.11. FIRST_VALUE() & LAST_VALUE()
# B) Queries

USE dandes_db;

-- Q1) FIRST_VALUE: Customer’s first order amount

SELECT
    customer_name, order_id, order_date, total_amount,
    FIRST_VALUE(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS first_order_amount
FROM myorders
ORDER BY customer_name, order_date;

-- Q2) LAST_VALUE (with correct frame): Customer’s latest order amount
SELECT
    customer_name, order_id, order_date, total_amount,
    LAST_VALUE(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS last_order_amount
FROM myorders
ORDER BY customer_name, order_date;


-- Q3) Compare each customer’s current order with first order

SELECT
    customer_name, order_id, order_date, total_amount,
    FIRST_VALUE(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS first_order_amount,
    total_amount -
    FIRST_VALUE(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS diff_from_first
FROM myorders
ORDER BY customer_name, order_date;

-- Q4) Writing Q3 with CTE

WITH first_order_CTE AS (
    SELECT
        customer_name, order_id, order_date, total_amount,
        FIRST_VALUE(total_amount) OVER (
            PARTITION BY customer_name
            ORDER BY order_date
        ) AS first_order_amount
    FROM myorders
)
SELECT
    customer_name, order_id, order_date, total_amount,
    first_order_amount,
    total_amount - first_order_amount AS diff_from_first
FROM first_order_CTE
ORDER BY customer_name, order_date;


-- Q5) Region-wise first and last sale amounts

SELECT
    region, order_id, order_date, total_amount,
    FIRST_VALUE(total_amount) OVER (
        PARTITION BY region
        ORDER BY order_date
    ) AS region_first_sale,
    LAST_VALUE(total_amount) OVER (
        PARTITION BY region
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS region_last_sale
FROM myorders
ORDER BY region, order_date;


-- Q6) Add trend between first and last order of Customer

WITH orders_with_first_last_CTE AS (
    SELECT
        customer_name, order_id, order_date, total_amount,
        FIRST_VALUE(total_amount) OVER (
            PARTITION BY customer_name
            ORDER BY order_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        ) AS first_order_amount,
        LAST_VALUE(total_amount) OVER (
            PARTITION BY customer_name
            ORDER BY order_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        ) AS last_order_amount
    FROM myorders
)
SELECT
    customer_name, order_id, order_date, total_amount, first_order_amount, last_order_amount,
    CASE
        WHEN last_order_amount > first_order_amount THEN 'Increased'
        WHEN last_order_amount < first_order_amount THEN 'Decreased'
        ELSE 'No change'
    END AS lifetime_trend
FROM orders_with_first_last_CTE
ORDER BY customer_name, order_date;

