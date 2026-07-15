# 6.10. Percentile Functions

-- Q1) Percentile rank of orders by total_amount
SELECT
    order_id,  total_amount,
    PERCENT_RANK() OVER (
        ORDER BY total_amount
    ) AS prcent_rank
FROM myorders
ORDER BY prcent_rank, total_amount;

-- Q2) Cumulative distribution of orders by total_amount
SELECT
    order_id,  total_amount,
    CUME_DIST() OVER (
        ORDER BY total_amount
    ) AS cum_dist
FROM myorders
ORDER BY cum_dist, total_amount;

-- Very useful for region-wise segmentation.

-- Q3) Percent Rank per region
WITH percent_rant_CTE AS (
SELECT
    region, order_id, total_amount,
    PERCENT_RANK() OVER (
        PARTITION BY region
        ORDER BY total_amount
    ) AS region_percent_rank
FROM myorders
ORDER BY region, region_percent_rank
)
SELECT region, order_id, total_amount, ROUND(region_percent_rank,2) as P_RANK
FROM percent_rant_CTE;


-- Q4) CUME_DIST per region
SELECT
    region, order_id, total_amount,
    CUME_DIST() OVER (
        PARTITION BY region
        ORDER BY total_amount
    ) AS region_cume_dist
FROM myorders
ORDER BY region, region_cume_dist;
