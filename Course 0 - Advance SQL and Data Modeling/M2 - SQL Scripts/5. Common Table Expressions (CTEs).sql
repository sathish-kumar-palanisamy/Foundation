# 5.1. Practice Lab – CTEs

# We’ll continue using the same tables:
-- customers(cid, cname, email, phone)
-- accounts(cid, accno, atype, bal)
-- address(cid, addid, street, city, state)

# 5.2. Simple CTE Example

-- Q1) Display customers with their balances using a CTE

WITH cust_bal_cte AS (
    SELECT cid, bal
    FROM accounts
)
SELECT cust.cname, cust.email, cb_cte.bal
FROM customers cust
JOIN cust_bal_cte cb_cte ON cust.cid = cb_cte.cid;

-- Q2) Customers having balance > 15000

WITH high_bal_cte AS (
    SELECT cid, bal
    FROM accounts
    WHERE bal > 15000
)
SELECT c.cname, c.email, hb_cte.bal
FROM customers c
JOIN high_bal_cte hb_cte ON c.cid = hb_cte.cid;

# 5.3. CTE with Joins Inside

-- Q3) Customers along with their city and balance

WITH cust_info_cte AS (
    SELECT c.cid, c.cname, a.bal, ad.city
    FROM customers c
    JOIN accounts a ON c.cid = a.cid
    JOIN address ad ON c.cid = ad.cid
)
SELECT cname, city, bal
FROM cust_info_cte;


# 5.4. Multiple CTEs

-- Q4) Using two CTEs to calculate average and filter results

WITH avg_bal_cte AS (
    SELECT AVG(bal) AS avg_balance
    FROM accounts
),
cust_bal_cte AS (
    SELECT c.cname, a.bal
    FROM customers c
    JOIN accounts a ON c.cid = a.cid
)
SELECT cname, bal
FROM cust_bal_cte, avg_bal_cte
WHERE cust_bal_cte.bal > avg_bal_cte.avg_balance;


# 5.5. Nested (Chained) CTEs

-- Q5) Find customers who live in “Blore” and have balance > city average

WITH city_avg_cte AS (
    SELECT ad.city, AVG(a.bal) AS avg_bal
    FROM accounts a
    JOIN address ad ON a.cid = ad.cid
    GROUP BY ad.city
),
cust_info_cte AS (
    SELECT c.cname, ad.city, a.bal
    FROM customers c
    JOIN accounts a ON c.cid = a.cid
    JOIN address ad ON c.cid = ad.cid
)
SELECT ci.cname, ci.city, ci.bal
FROM cust_info_cte ci
JOIN city_avg_cte ca ON ci.city = ca.city
WHERE ci.bal > ca.avg_bal
  AND ci.city = 'Blore';

# 5.6. Recursive CTE 
# Practice Lab – Recursive CTE

# Step 1: Create Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30),
    manager_id INT
);

# Step 2: Insert Sample Records

INSERT INTO employees VALUES
(1, 'Srinivas',   NULL),   -- CEO (top-level)
(2, 'Hello',   1),      -- Reports to Srinivas
(3, 'SD', 1),      -- Reports to Srinivas
(4, 'Vas',  2),      -- Reports to Hello
(5, 'aaa',  2),      -- Reports to Hello
(6, 'bbb', 3),      -- Reports to SD
(7, 'ccc',    4);      -- Reports to Vas


# Recursive CTE Query

-- Q1) Display all employees with their reporting hierarchy

WITH RECURSIVE emp_hierarchy_cte AS (
    -- Base Case: Top-level employee(s)
    SELECT emp_id, emp_name, manager_id, 1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    -- Recursive Part: Find subordinates of previous level
    SELECT e.emp_id, e.emp_name, e.manager_id, eh_cte.level + 1
    FROM employees e
    JOIN emp_hierarchy_cte eh_cte ON e.manager_id = eh_cte.emp_id
)
SELECT emp_id, emp_name, manager_id, level
FROM emp_hierarchy_cte
ORDER BY level, manager_id;

