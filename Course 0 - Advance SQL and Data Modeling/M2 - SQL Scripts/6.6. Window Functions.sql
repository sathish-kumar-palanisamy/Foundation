# 6.6. LAG() & LEAD()
-- B) Queries

-- Q1) Compare each order's total_amount with previous order (overall timeline)
-- Oldest → Newest order

SELECT * FROM myorders;

SELECT
    order_id,  customer_name, order_date, total_amount,
    LAG(total_amount)  OVER (
		ORDER BY order_date, order_id
    ) AS prev_amount,
    LEAD(total_amount) OVER (
		ORDER BY order_date, order_id
    ) AS next_amount
FROM myorders
ORDER BY order_date, order_id;

-- Q2) Compare each customer's orders (trend per customer)
-- Perfect for customer purchase history.

SELECT
    customer_name, order_id, order_date, total_amount,
    LAG(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS prev_order_amount,
    LEAD(total_amount) OVER (
        PARTITION BY customer_name
        ORDER BY order_date
    ) AS next_order_amount
FROM myorders
ORDER BY customer_name, order_date;


-- Q3) LAG() with default value (avoid NULLs)

SELECT
    order_id, order_date, total_amount,
    LAG(total_amount, 1, 0) OVER (
      ORDER BY order_date
    ) AS prev_amount_default_0
FROM myorders;


-- Q4) LEAD() to predict next expected amount

SELECT
    order_id, order_date,  total_amount,
    LEAD(total_amount, 1, 0) OVER (
	  ORDER BY order_date
	) AS next_order_amount
FROM myorders;


-- Q5) Show difference between current and previous order amount(Overall timeline)

SELECT
    order_id, customer_name, order_date, total_amount,
    LAG(total_amount) OVER (
		ORDER BY order_date
    ) AS prev_amount,
    (total_amount - LAG(total_amount) OVER (ORDER BY order_date)) AS diff_from_previous
FROM myorders
ORDER BY order_date;

-- Q5 with CTE

WITH amount_diff_CTE AS (
SELECT
    order_id, customer_name, order_date, total_amount,
    LAG(total_amount) OVER (
		ORDER BY order_date
    ) AS prev_amount
FROM myorders
ORDER BY order_date
) 
SELECT order_id, customer_name, order_date, total_amount, prev_amount, (total_amount - prev_amount) as diffs
FROM amount_diff_CTE
ORDER BY order_date;


-- Q6) Find customers whose purchase amount increased compared to previous order(Positive Trend)

WITH amount_diff_CTE AS (
SELECT
    order_id, customer_name, order_date, total_amount,
    LAG(total_amount,1,0) OVER (
        PARTITION BY customer_name
		ORDER BY order_date,order_id
    ) AS prev_amount
FROM myorders
) 
SELECT order_id, customer_name, order_date, total_amount, prev_amount, (total_amount - prev_amount) as diffs
FROM amount_diff_CTE
WHERE total_amount > prev_amount
ORDER BY customer_name;



-- Q7) Region wise - Negative Trend

WITH amount_diff_CTE AS (
SELECT
    order_id, customer_name, region, order_date, total_amount,
    LAG(total_amount,1,0) OVER (
        PARTITION BY region
		ORDER BY order_date,order_id
    ) AS prev_amount
FROM myorders
) 
SELECT order_id, customer_name, region, order_date, total_amount, prev_amount, (total_amount - prev_amount) as diffs
FROM amount_diff_CTE
WHERE total_amount < prev_amount
ORDER BY region;

