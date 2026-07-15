# 4.2. Example — Using JOIN

-- Goal: Customers with accounts (show balance)
SELECT cust.cname, acc.accno, acc.bal
FROM customers cust
JOIN accounts acc ON cust.cid = acc.cid;

# How It Works
-- SQL joins rows where cust.cid = acc.cid
-- Returns combined customer + account data in one result

# 4.3. Example —Using Subquery

-- Goal: Same output but using subquery

SELECT cust.cname
FROM customers cust
WHERE cust.cid IN (SELECT acc.cid FROM accounts acc);

# How It Works
-- Inner query gets all cids from accounts
-- Outer query returns customers whose cid appears inside that list

# 4.4. Example — JOIN vs Scalar Subquery

-- Goal: Show each customer’s balance (two methods)

-- JOIN Version
SELECT cust.cname, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid;

-- Scalar Subquery Version
SELECT cust.cname,
       (SELECT acc1.bal FROM accounts acc1 WHERE acc1.cid = cust.cid) AS balance
FROM customers cust;

# 4.5. Example — Nested Subquery vs Multi-Table JOIN

-- Goal: Customers living in cities where at least one person has balance > 15000.

-- Nested Subquery
SELECT cust.cname, add1.city
FROM customers cust
JOIN address add1 ON cust.cid = add1.cid
WHERE add1.city IN (
    SELECT add2.city
    FROM address add2
    JOIN accounts acc2 ON add2.cid = acc2.cid
    WHERE acc2.bal > 15000
);

-- Equivalent JOIN Version
SELECT DISTINCT cust.cname, add1.city
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
WHERE acc1.bal > 15000;

# 4.6. Example — Correlated Subquery vs JOIN

-- Goal: Customers whose balance is > their city average.

-- Correlated Subquery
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

-- JOIN + GROUP BY
SELECT cust.cname, add1.city, acc1.bal
FROM customers cust
JOIN accounts acc1 ON cust.cid = acc1.cid
JOIN address add1 ON cust.cid = add1.cid
JOIN (
    SELECT add2.city, AVG(acc2.bal) AS avg_bal
    FROM accounts acc2
    JOIN address add2 ON acc2.cid = add2.cid
    GROUP BY add2.city
) AS city_avg
  ON add1.city = city_avg.city
WHERE acc1.bal > city_avg.avg_bal;

