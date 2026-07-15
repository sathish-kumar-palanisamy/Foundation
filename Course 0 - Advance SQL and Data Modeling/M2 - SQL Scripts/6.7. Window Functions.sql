# 6.7. Running Total (Cumulative SUM)
-- C) Queries

-- Q1) Running Total of all orders (full timeline)

SELECT
    order_id, customer_name, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date, order_id
    ) AS running_total
FROM myorders
ORDER BY order_date, order_id;

-- Q2) Running Total per region

SELECT
    region, order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        PARTITION BY region
        ORDER BY order_date, order_id
    ) AS region_running_total
FROM myorders
ORDER BY region, order_date;

# Each region gets its own cumulative total.

-- Q3) Running Total per customer

SELECT
    customer_name, order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS customer_running_total
FROM myorders
ORDER BY customer_name, order_date;

# Shows customer’s lifetime spending pattern.

-- Q4) Running Total using CTE 

WITH running_CTE AS (
    SELECT
        order_id, customer_name, order_date, total_amount,
        SUM(total_amount) OVER (
            PARTITION BY customer_name
            ORDER BY order_date
        ) AS running_total
    FROM myorders
)
SELECT *
FROM running_CTE
ORDER BY customer_name, order_date;


