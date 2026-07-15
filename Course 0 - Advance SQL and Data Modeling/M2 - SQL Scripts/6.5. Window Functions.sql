# 6.5. NTILE(n)
-- B) Queries

-- Q1) Divide all orders into 4 buckets (quartiles) based on total_amount

SELECT
    order_id, customer_name, region, product_name, order_date, total_amount,
    NTILE(4) OVER (
		ORDER BY total_amount DESC
	) AS amount_quartile
FROM myorders
ORDER BY amount_quartile, total_amount DESC;

-- Q2) NTILE(3) – Divide orders into 3 performance tiers

SELECT
    order_id,   customer_name,  region,  total_amount,
    NTILE(3) OVER (
		ORDER BY total_amount DESC
    ) AS performance_tier
FROM myorders
ORDER BY performance_tier, total_amount DESC;


-- Q3) NTILE(3) per region (quartiles inside each region)
-- Helpful to compare “top performers inside each region”.

SELECT
    order_id, customer_name, region, total_amount,
    NTILE(3) OVER (
        PARTITION BY region
        ORDER BY total_amount DESC
    ) AS region_quartile
FROM myorders
ORDER BY region, region_quartile, total_amount DESC;

-- Q4) NTILE(10) – Decile distribution (advanced analytics)

SELECT
    order_id, customer_name, total_amount,
    NTILE(10) OVER (
		ORDER BY total_amount DESC
	) AS decile
FROM myorders
ORDER BY decile, total_amount DESC;


