# 6.9. Frame Clauses (ROWS BETWEEN…)
-- B) Queries

-- Q1) Running Total (default frame)
-- Uses UNBOUNDED PRECEDING automatically

USE dandes_db;

SELECT
    order_id, order_date,total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
    ) AS running_total
FROM myorders
ORDER BY order_date;

-- Above is same as Below with the adition of Default Frame

SELECT
    order_id, order_date,total_amount,
    SUM(total_amount) OVER (
     ORDER BY order_date
     RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
   ) AS running_total
FROM myorders
ORDER BY order_date;


-- Q2) Running Total 
SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS moving_total_3
FROM myorders
ORDER BY order_date;


-- Q3) 3-row Moving Total
SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_total_3
FROM myorders
ORDER BY order_date;

-- Q3) 3-row window centered around current row

SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
    ) AS centered_total
FROM myorders
ORDER BY order_date;

-- Q4) UNBOUNDED FOLLOWING
-- Backward cumulative totals:

SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
    ) AS backward_running_total
FROM myorders;

-- Q5) Frame Clause with PARTITION BY

SELECT
    region, order_id, total_amount,
    SUM(total_amount) OVER (
        PARTITION BY region
        ORDER BY order_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS region_moving_total_3
FROM myorders
ORDER BY region, order_date;

# Each region gets its own sliding window.


# ROWS vs RANGE — Key Difference
-- Create Table

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    total_amount INT
);

-- Insert Sample Data

INSERT INTO orders (order_id, order_date, total_amount) VALUES
(1, '2025-01-01', 100),
(2, '2025-01-02', 200),
(3, '2025-01-02', 300),
(4, '2025-01-03', 400),
(5, '2025-01-04', 500);

SELECT * FROM orders;

-- Case 1: Using ROWS

SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS rows_sum
FROM orders;

-- Case 2: Using RANGE

SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date
        RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS range_sum
FROM orders;