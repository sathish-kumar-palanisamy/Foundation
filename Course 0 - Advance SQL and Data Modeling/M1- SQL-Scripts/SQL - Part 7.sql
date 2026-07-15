# Practice Lab - Subqueries

# Use the same 3 tables from previous lab:
# customers, accounts, and address

USE dandes_db;

SELECT * FROM customers;
SELECT * FROM accounts;
SELECT * FROM address;

-- Q1) Display the balance of the customer whose phone is 333
# Without Subquery
SELECT cid FROM customers WHERE phone = 333;        -- Inner Query
SELECT bal FROM accounts WHERE mycid = 103;         -- Outer Query

# With Subquery

SELECT bal
FROM accounts
WHERE mycid = (SELECT cid FROM customers WHERE phone = 333);

-- Q2) Display AccNo and Bal of customers who are staying in Blore
# Without Subquery
SELECT mycid FROM address WHERE city = 'Blore';
SELECT accno, bal FROM accounts WHERE mycid IN (101, 102, 103); #

# With Subquery
SELECT accno, bal
FROM accounts
WHERE mycid IN (SELECT mycid FROM address WHERE city = 'Blore');

-- Q3) Display the City of customer whose email is ‘ccc@jlc’
SELECT city
FROM address
WHERE mycid = (SELECT cid FROM customers WHERE email = 'ccc@jlc');

-- Q4) Display cname, email, and phone of the customer whose accno = 12345

SELECT cname, email, phone
FROM customers
WHERE cid = (SELECT mycid FROM accounts WHERE accno = 12345);

-- Q5) Display customers who are not maintaining minimum balance (< 20000)
SELECT *
FROM customers
WHERE cid IN (SELECT mycid FROM accounts WHERE bal < 20000);

-- Q5A) Display customers(personal+accounts) who are not maintaining minimum balance (< 15000) 
-- and staying in Bangalore and Delhi

SELECT cname,email,phone,accno,bal
FROM customers cust 
INNER JOIN accounts acc 
ON cust.cid=acc.mycid AND acc.bal < 15000 AND cid IN (SELECT mycid FROM address WHERE city IN ('Blore','Delhi'));


-- Q6) Display cname, email, street, city of customers not maintaining Min Balance (< 20000)
SELECT cname, email, street, city
FROM customers c
INNER JOIN address a
ON c.cid = a.mycid
WHERE c.cid IN (SELECT mycid FROM accounts WHERE bal < 20000);

-- or (alternative using LEFT JOIN)

SELECT cname, email, street, city
FROM customers c
LEFT JOIN address a
ON c.cid = a.mycid
WHERE c.cid IN (SELECT mycid FROM accounts WHERE bal < 20000);

# Demonstrates subquery + join combination.

# Creating New Tables from Queries

-- Q7) Create table with all columns and data from customers
-- Table Structure, All Rows, All Columns

CREATE TABLE mycust1 AS
SELECT * FROM customers;

SELECT * FROM mycust1;

-- Q8) Create table with selected columns and data
CREATE TABLE mycust2 AS
SELECT cid, cname, phone
FROM customers;

SELECT * FROM mycust2;

-- Q9) Create table with structure only (no data)
CREATE TABLE mycust3 AS
SELECT * FROM customers WHERE 1 = 2;

SELECT * FROM mycust3;

-- Q10) Create table with selected columns and no data
CREATE TABLE mycust4 AS
SELECT cid, cname, phone
FROM customers
WHERE 1 = 2;

SELECT * FROM mycust4;

-- Q11) Create table with data filtered by condition
CREATE TABLE myadd1 AS
SELECT * FROM address
WHERE city = 'Blore';

SELECT * FROM myadd1;

-- Q12) Create table from customers, accounts, and address (joined)
CREATE TABLE cust_full_info AS
SELECT c.cid, c.cname, c.email, a.accno, a.bal, ad.city, ad.state
FROM customers c
INNER JOIN accounts a ON c.cid = a.mycid
INNER JOIN address ad ON c.cid = ad.mycid;

SELECT * FROM cust_full_info;

