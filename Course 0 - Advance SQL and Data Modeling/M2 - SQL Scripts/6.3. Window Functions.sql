# 6.3. ROW_NUMBER()

-- Q1) List all orders with a sequence number based on order_date (oldest order = 1).

SELECT
    order_id, customer_name, region, product_name,  order_date,  total_amount,
    ROW_NUMBER() OVER (
        ORDER BY order_date, order_id
    ) AS row_num
FROM myorders
ORDER BY order_date, order_id;


-- Q2) Writing Q1) With CTE 

WITH orders_CTE AS (
    SELECT
         order_id, customer_name, region, product_name,  order_date,  total_amount,
        ROW_NUMBER() OVER (
            ORDER BY order_date, order_id 
        ) AS row_num
    FROM myorders
)
SELECT  * 
FROM orders_CTE
ORDER BY order_date, order_id;

-- Q3) Writing Q1) With CTE and Showing only rows 11–20

WITH orders_CTE AS (
    SELECT
         order_id, customer_name, region, product_name,  order_date,  total_amount,
        ROW_NUMBER() OVER (
            ORDER BY order_date, order_id
        ) AS row_num
    FROM myorders
)
SELECT  * 
FROM orders_CTE
WHERE row_num BETWEEN 11 AND 20
ORDER BY row_num;


-- Q4) For each region, order the orders by highest total_amount first,
-- and assign a row number inside each region.

-- This is Top-N per group pattern.

SELECT
   order_id, customer_name, region, product_name, order_date, total_amount,
    ROW_NUMBER() OVER (
        PARTITION BY region
        ORDER BY total_amount DESC
    ) AS row_num_in_region
FROM myorders
ORDER BY region, row_num_in_region;

-- Q5)  Writing Q4) With CTE 

WITH region_orders_CTE AS (
    SELECT
       order_id, customer_name, region, product_name, order_date, total_amount,
        ROW_NUMBER() OVER (
            PARTITION BY region
            ORDER BY total_amount DESC
        ) AS row_num_in_region
    FROM myorders
)
SELECT
    order_id, customer_name, region, product_name, order_date, total_amount, row_num_in_region
FROM region_orders_CTE
ORDER BY region, row_num_in_region;

-- Q6)  Top 3 per region 

WITH region_orders_CTE AS (
    SELECT
      order_id, customer_name, region, product_name, order_date, total_amount,
         ROW_NUMBER() OVER (
            PARTITION BY region
            ORDER BY total_amount DESC
        ) AS row_num_in_region
    FROM myorders
)
SELECT  * 
FROM region_orders_CTE
WHERE row_num_in_region <= 3
ORDER BY region, row_num_in_region;

