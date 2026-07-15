# 3. Advanced Subqueries

# 3.1. Practice Lab - Advanced Subqueries
-- We’re continuing with the same dataset:

-- customers(cid, cname, email, phone)
-- accounts(cid, accno, atype, bal)
-- address(cid, addid, street, city, state)

# 3.2. Scalar Subqueries (in SELECT List)

# Single Value (One Row, One Column)

-- Q1) Display each customer with their account balance
SELECT cname,
       (SELECT bal FROM accounts a WHERE a.cid = c.cid) AS balance
FROM customers c;

# How It Works:
-- Inner query finds bal from accounts where cid matches outer row.
-- Runs once per customer.
-- If no matching account → returns NULL.


-- Q2) Display each customer with their city
SELECT cname,
       (SELECT city FROM address ad WHERE ad.cid = c.cid) AS city
FROM customers c;

# How It works
-- Inner query finds the city from address where cid matches the outer row.
-- It runs once for each customer.
-- If no matching address → returns NULL.

# Derived / Calculated Column

-- Q3) Display each customer with their balance after adding 10% bonus

SELECT cname,
       (SELECT bal * 1.10 FROM accounts a WHERE a.cid = c.cid) AS new_balance
FROM customers c;

# How It works
-- Subquery returns a computed value (bal * 1.10).
-- Works like a derived column inside the main query.

-- Q4) Display customer with both balance and city using subqueries
SELECT cname,
       (SELECT bal FROM accounts a WHERE a.cid = c.cid) AS balance,
       (SELECT city FROM address ad WHERE ad.cid = c.cid) AS city
FROM customers c;

# How It works
-- Subqueries fetch matching values from accounts and address.
-- Each subquery returns a single value for that customer.
-- Values appear as derived columns inside the main query.


# 3.3. Scalar Subquery vs JOIN (Performance & Use Case)
# Example: Customers with Their Account Balance

-- Approach 1 — Scalar Subquery

SELECT c.cname,
       (SELECT a.bal
        FROM accounts a
        WHERE a.cid = c.cid) AS balance
FROM customers c;


# How It works
-- Inner query runs once for each row of the customers table.
-- For every customer, it looks up the corresponding balance from accounts.
-- If no account exists, balance will be NULL.


-- Approach 2 — JOIN
SELECT c.cname, a.bal
FROM customers c
LEFT JOIN accounts a
USING (cid);


# 3.4. Correlated Subqueries
# Inner query references the outer table’s column, creating a correlation.

-- Q1) Customers Having Balance > Average Balance

SELECT cust.cname, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
WHERE acc1.bal > (SELECT AVG(bal) FROM accounts);


-- Q2) Customers Whose Balance Is Greater Than Their City’s Average(Correlated Subquery)

SELECT cust.cname, add1.city, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
WHERE acc1.bal > (
    SELECT AVG(acc2.bal)
    FROM accounts acc2
    JOIN address add2 ON acc2.cid = add2.cid
    WHERE add2.city = add1.city
);


-- Q3) Customers Whose Balance Is Greater Than Their City’s Average (Using JOINs)

SELECT cust.cname, add1.city, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
WHERE acc1.bal > (
    SELECT AVG(acc2.bal)
    FROM accounts acc2
    JOIN address add2 ON acc2.cid = add2.cid
    WHERE add2.city = add1.city
);


-- Q4) Customers Having the Maximum Balance in Their City (Correlated Subquery)

SELECT cust.cname, add1.city, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
WHERE acc1.bal = (
    SELECT MAX(acc2.bal)
    FROM accounts acc2
    JOIN address add2 ON acc2.cid = add2.cid
    WHERE add2.city = add1.city
);

-- Q5) Customers Having the Maximum Balance in Their City (Using JOINs)

SELECT add1.city, cust.cname, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
JOIN (
    SELECT add2.city, MAX(acc2.bal) AS max_bal
    FROM accounts acc2
    JOIN address add2 ON acc2.cid = add2.cid
    GROUP BY add2.city
) AS city_max
  ON add1.city = city_max.city
 AND acc1.bal  = city_max.max_bal;

# 3.5. Correlated vs Independent Subquery

-- a) Independent Subquery — Customers with Balance > Global Average

SELECT cust.cname, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
WHERE acc1.bal > (SELECT AVG(bal) FROM accounts);

# How It Works
-- Inner query → returns one constant value (global average).
-- Outer query → compares all customers to that single value.
-- Executes once → ✅ faster.

-- b) Correlated Subquery — Customers with Balance > City Average

SELECT cust.cname, add1.city, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
WHERE acc1.bal > (
    SELECT AVG(acc2.bal)
    FROM accounts acc2
    JOIN address add2 ON acc2.cid = add2.cid
    WHERE add2.city = add1.city
);

# How It Works
-- Inner query → recalculates city average for each customer’s city.
-- Executes once per outer row → slower but more specific.
-- Correlation happens via add2.city = add1.city.


# 3.6. EXISTS / NOT EXISTS & Performance

-- Q1) Customers Having an Account

SELECT cust.cname
FROM customers cust
WHERE EXISTS (
    SELECT 1
    FROM accounts acc1
    WHERE acc1.cid = cust.cid
);

# How It Works
-- Outer Query: Reads each customer.
-- Inner Query: Checks accounts for matching cid.
-- Condition: If a matching account exists → TRUE.
-- Final Output: Customers who have an account.

-- Q2) Customers Without Any Account
SELECT cust.cname
FROM customers cust
WHERE NOT EXISTS (
    SELECT 1
    FROM accounts acc1
    WHERE acc1.cid = cust.cid
);

# How It Works
-- Outer Query: Reads each customer.
-- Inner Query: Checks accounts for same cid.
-- Condition: If no account found → TRUE.
-- Final Output: Customers who don’t have any account.

-- Q3) Customers Living in ‘Blore’ Having an Account
SELECT cust.cname, cust.email, cust.phone
FROM customers cust
WHERE EXISTS (
    SELECT 1
    FROM accounts acc1
    WHERE acc1.cid = cust.cid
)
AND EXISTS (
    SELECT 1
    FROM address add1
    WHERE add1.cid = cust.cid
      AND add1.city = 'Blore'
);

# How It Works
-- 1st EXISTS: Has account?
-- 2nd EXISTS: Lives in Blore?
-- Condition: Both must be TRUE.
-- Final Output: Customers who have an account AND live in Blore.

-- Q4) Customers Having High Balance Accounts (> 15000)
SELECT cust.cname
FROM customers cust
WHERE EXISTS (
    SELECT 1
    FROM accounts acc1
    WHERE acc1.cid = cust.cid
      AND acc1.bal > 15000
);

# How It Works
-- Inner Query: Looks for matching cid + balance > 15000.
-- Condition: If found → TRUE.
-- Final Output: Customers who have an account with balance > 15000.


-- Q5) Customers Who Don’t Have an Address
SELECT cust.cname
FROM customers cust
WHERE NOT EXISTS (
    SELECT 1
    FROM address add1
    WHERE add1.cid = cust.cid
);

# How It Works
-- Inner Query: Looks for matching cid in address table.
-- Condition: If no address exists → TRUE.
-- Final Output: Customers without an address.

-- Q6) Customers Living in ‘Pune’
SELECT cust.cname, cust.email, cust.phone
FROM customers cust
WHERE EXISTS (
    SELECT 1
    FROM address add1
    WHERE add1.cid = cust.cid
      AND add1.city = 'Pune'
);

# How It Works
-- Outer Query: Reads each customer.
-- Inner Query: Searches address table for matching cid AND city = 'Pune'.
-- Condition: If at least one address in Pune exists → TRUE.
-- Final Output: Customers who live in Pune.

# 3.7. EXISTS vs IN

-- Using IN
SELECT cust.cname
FROM customers cust
WHERE cust.cid IN (SELECT acc1.cid FROM accounts acc1);

-- Using EXISTS
SELECT cust.cname
FROM customers cust
WHERE EXISTS (
    SELECT 1
    FROM accounts acc1
    WHERE acc1.cid = cust.cid
);

# Output
-- Both return the same result → customers who have accounts.

# 3.8. EXISTS vs JOIN

-- Using JOIN
SELECT DISTINCT cust.cname
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid;

-- Using EXISTS
SELECT cust.cname
FROM customers cust
WHERE EXISTS (
    SELECT 1
    FROM accounts acc1
    WHERE acc1.cid = cust.cid
);

# Same Output
-- Both return customers who have at least one account.

