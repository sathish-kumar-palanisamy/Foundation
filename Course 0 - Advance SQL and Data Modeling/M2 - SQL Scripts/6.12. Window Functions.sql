# 6.12. Running Percentage (% Contribution)
# B) Queries
USE dandes_db;

-- Q1) Running Percentage of Total Sales (using CTE)

WITH sales_running_CTE AS (
    SELECT
        order_id, order_date, total_amount,
        -- 1) Running total by date + order
        SUM(total_amount) OVER (
            ORDER BY order_date, order_id
        ) AS running_total,
        -- 2) Total sum of all orders
        SUM(total_amount) OVER () AS total_sum
    FROM myorders
)
SELECT
    order_id, order_date, total_amount, running_total, total_sum,
     ROUND( (running_total * 100.0) / total_sum, 2 ) AS running_percentage 
FROM sales_running_CTE
ORDER BY order_date, order_id;


-- Q2) Running % by Region (using CTE)

WITH region_sales_running_CTE AS (
    SELECT
        region, order_id, order_date, total_amount,
        -- Running total for each region
        SUM(total_amount) OVER (
            PARTITION BY region
            ORDER BY order_date, order_id
        ) AS region_running_total,
        -- Total sum per region
        SUM(total_amount) OVER (PARTITION BY region) AS region_total_sum
    FROM myorders
)
SELECT
    region,  order_id,  order_date,  total_amount,  region_running_total,  region_total_sum,
 ROUND( (region_running_total * 100.0) / region_total_sum, 2 ) AS region_running_percentage
 FROM region_sales_running_CTE
ORDER BY region, order_date, order_id;


-- Q3) Running % per Customer (Lifetime Contribution)

WITH customer_running_CTE AS (
    SELECT
        customer_name,  order_id, order_date, total_amount,
        -- Running total for each customer
        SUM(total_amount) OVER (
            PARTITION BY customer_name
            ORDER BY order_date
        ) AS customer_running_total,
        -- Total purchase value of each customer
        SUM(total_amount) OVER (PARTITION BY customer_name) AS customer_total_sum
    FROM myorders
)
SELECT
   customer_name,  order_id, order_date, total_amount,  customer_running_total,  customer_total_sum,
   ROUND( (customer_running_total * 100.0) / customer_total_sum, 2 ) AS customer_running_percentage
FROM customer_running_CTE
ORDER BY customer_name, order_date;

-- Q4) Running Percentage of Sales per Month

WITH monthly_sales_running_CTE AS (
    SELECT
        order_id, order_date,   total_amount,
        DATE_FORMAT(order_date, '%Y-%m') AS order_month,
        -- Running total inside each month
        SUM(total_amount) OVER (
            PARTITION BY DATE_FORMAT(order_date, '%Y-%m')
            ORDER BY order_date, order_id
        ) AS month_running_total,
        -- Total sales for that month
        SUM(total_amount) OVER (
            PARTITION BY DATE_FORMAT(order_date, '%Y-%m')
        ) AS month_total_sum
    FROM myorders
)
SELECT
    order_month, order_id, order_date,  total_amount,  month_running_total, month_total_sum,
    ROUND( (month_running_total * 100.0) / month_total_sum, 2 ) AS month_running_percentage
FROM monthly_sales_running_CTE
ORDER BY order_month, order_date, order_id;


-- Q5) Top Contributors: 80% Cumulative Contribution (Pareto 80/20)
-- One of the most common business analytics queries.

WITH sales_running_CTE AS (
    SELECT
        order_id, customer_name, order_date, total_amount,
        -- Running total sorted by highest value
        SUM(total_amount) OVER (
            ORDER BY total_amount DESC
        ) AS running_total,
        -- Total revenue
        SUM(total_amount) OVER () AS total_sum
    FROM myorders
)
SELECT *
FROM sales_running_CTE
WHERE (running_total * 100.0) / total_sum >= 80
ORDER BY total_amount DESC;


