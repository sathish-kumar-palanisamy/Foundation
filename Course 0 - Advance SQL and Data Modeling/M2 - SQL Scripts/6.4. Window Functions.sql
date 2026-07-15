# 6.4.RANK() and DENSE_RANK()

SELECT * FROM myorders;

-- Q1) Rank orders by total_amount (highest first) across the entire table

SELECT 
       order_id, customer_name,  region, product_name, order_date, total_amount,
    RANK() OVER (  
		ORDER BY total_amount DESC 
    ) AS sale_rank,
    DENSE_RANK() OVER ( 
		ORDER BY total_amount DESC 
    ) AS sale_dense_rank
FROM myorders
ORDER BY sale_rank;


-- Q2)  Writing Q1 With CTE 

WITH ranked_orders_CTE AS (
  SELECT 
       order_id, customer_name,  region, product_name, order_date, total_amount,
    RANK() OVER (  
		ORDER BY total_amount DESC 
    ) AS sale_rank,
    DENSE_RANK() OVER ( 
		ORDER BY total_amount DESC 
    ) AS sale_dense_rank
FROM myorders
)
SELECT *
FROM ranked_orders_CTE 
ORDER BY sale_rank;

-- Q3) Top 5 highest orders using ranking

WITH ranked_orders_CTE AS (
    SELECT
       order_id, customer_name,  region, product_name, order_date, total_amount,
        RANK() OVER (
			ORDER BY total_amount DESC
		) AS sale_rank
    FROM myorders
)
SELECT *
FROM ranked_orders_CTE 
WHERE sale_rank <= 5
ORDER BY sale_rank;


-- Q4) Rank orders within each region (highest first)
-- Very useful for “Top orders per region” analysis.


SELECT
    order_id, customer_name,  region,  product_name, order_date, total_amount,
    RANK() OVER ( 
		PARTITION BY region 
        ORDER BY total_amount DESC 
    ) AS region_rank,
    DENSE_RANK() OVER ( 
		PARTITION BY region  
		ORDER BY total_amount DESC 
    ) AS region_dense_rank
FROM myorders
ORDER BY region, region_rank;

-- Q5) Writing Q4 With CTE 

WITH region_ranked_CTE AS (
    SELECT 
        order_id, customer_name, region, product_name, order_date, total_amount,
        RANK() OVER (
            PARTITION BY region
            ORDER BY total_amount DESC
        ) AS region_rank
    FROM myorders
)
SELECT *
FROM region_ranked_CTE 
ORDER BY region, region_rank;

-- Q6) Top 3 highest orders per region (most common use-case)

WITH region_ranked_CTE AS (
    SELECT
         order_id, customer_name, region, product_name, order_date, total_amount,
        RANK() OVER (
            PARTITION BY region
            ORDER BY total_amount DESC
        ) AS region_rank
    FROM myorders
)
SELECT *
FROM region_ranked_CTE 
WHERE region_rank <= 3
ORDER BY region, region_rank;
