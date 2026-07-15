# 6.8. Moving Total & Moving Average (Rolling Windows)
-- B) Queries

-- Q1) 3-row Moving Total (rolling sum)

SELECT
    order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date, order_id
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_total_3
FROM myorders
ORDER BY order_date, order_id;

-- Q2) 3-row Moving Average

WITH moving_CTE AS(
SELECT
    order_id, order_date, total_amount,
    AVG(total_amount) OVER (
        ORDER BY order_date, order_id
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg
FROM myorders
ORDER BY order_date
)
SELECT order_id, order_date, total_amount, ROUND(moving_avg,2)
FROM moving_CTE;


-- Q3) Moving Total per region

SELECT
    region, order_id, order_date, total_amount,
    SUM(total_amount) OVER (
        PARTITION BY region
        ORDER BY order_date, order_id
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS region_moving_total_3
FROM myorders
ORDER BY region, order_date;

-- Q4) 7-row Moving Total (Weekly trend)

SELECT
    order_id, order_date,  total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date,order_id
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS moving_total_7
FROM myorders;

-- Q5) 7-row Moving Total (Weekly trend) - Q4 with CTE

WITH weekly_trend_CTE AS (
SELECT
    order_id, order_date,  total_amount,
    SUM(total_amount) OVER (
        ORDER BY order_date,order_id
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS moving_total_7
FROM myorders
)
SELECT * FROM weekly_trend_CTE;


-- Q6) Moving Totals & Averages using CTE

WITH moving_CTE AS (
    SELECT
        order_id, order_date, total_amount,
        SUM(total_amount) OVER (
            ORDER BY order_date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS moving_total,
        AVG(total_amount) OVER (
            ORDER BY order_date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS moving_avg
    FROM myorders
)
SELECT order_id, order_date, total_amount,ROUND(moving_total,3) AS MTotal,ROUND(moving_avg,3) as MAverage
FROM moving_CTE
ORDER BY order_date;

