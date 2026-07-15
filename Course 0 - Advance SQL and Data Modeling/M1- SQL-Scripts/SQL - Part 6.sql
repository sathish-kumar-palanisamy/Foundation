# 6.4. Practice Lab – Joins

# Step 1: Create Tables

CREATE TABLE customers (
    cid INT PRIMARY KEY,
    cname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT NOT NULL UNIQUE
);

CREATE TABLE accounts (
    mycid INT,
    accno INT PRIMARY KEY,
    atype CHAR(2) NOT NULL,
    bal DOUBLE NOT NULL
);

CREATE TABLE address (
    mycid INT,
    addid INT PRIMARY KEY,
    street CHAR(15) NOT NULL,
    city CHAR(15) NOT NULL,
    state CHAR(15) NOT NULL
);

# Step 2: Insert Sample Records

insert into customers values(101,'sri','sri@jlc',111); 
insert into customers values(102,'vas','vas@jlc',222); 
insert into customers values(103,'sd','sd@jlc',333); 
insert into customers values(104,'ds','ds@jlc',444); 
insert into customers values(105,'hello','hello@jlc',555); 
insert into customers values(106,'hai','hai@jlc',666); 
insert into customers values(107,'aaa','aaa@jlc',777); 
insert into customers values(108,'bbb','bbb@jlc',888); 
insert into customers values(109,'ccc','ccc@jlc',999);

insert into accounts values(101,12345,'SA',5000); 
insert into accounts values(102,12346,'SA',15000); 
insert into accounts values(103,12347,'SA',25000); 
insert into accounts values(107,12348,'SA',3000); 
insert into accounts values(108,12349,'SA',13000); 
insert into accounts values(109,12350,'SA',18000);
insert into accounts values(120,12351,'SA',25000);

insert into address values(101,1,'BTM','Blore','KA'); 
insert into address values(102,2,'MHA','Blore','KA'); 
insert into address values(103,3,'P1','Pune','MH'); 
insert into address values(104,4,'D1','Delhi','Delhi'); 
insert into address values(109,5,'D2','Delhi','Delhi'); 
insert into address values(110,6,'P2','Pune','MH'); 
insert into address values(111,7,'H1','Hyd','TG'); 
insert into address values(112,8,'pp','Patna','BR');


SELECT * FROM customers ;
SELECT * FROM accounts ;
SELECT * FROM address ;

# A) INNER JOIN (EQUI JOIN)
-- Matching rows 

-- Q1) Customers with matching accounts
SELECT cid, cname, phone, accno, bal
FROM customers c
INNER JOIN accounts a
ON c.cid = a.mycid;

-- Q2) Customers with matching address
SELECT cid, cname, phone, city, state
FROM customers c
INNER JOIN address ad
ON c.cid = ad.mycid;

-- Q3) Combine customers, accounts, and address
SELECT cid, cname, phone, accno, bal, city, state
FROM customers c
INNER JOIN accounts a ON c.cid = a.mycid
INNER JOIN address ad ON c.cid = ad.mycid;


# B) LEFT OUTER JOIN
-- Matching rows + remaining in the Left side

-- Q1) Customers and their accounts (include customers without accounts)
SELECT c.cid, c.cname, a.accno, a.bal
FROM customers c
LEFT JOIN accounts a ON c.cid = a.mycid;

-- Q2) Customers with their addresses (include customers without address)
SELECT c.cid, c.cname, ad.city, ad.state
FROM customers c
LEFT JOIN address ad ON c.cid = ad.mycid;

-- Q3) Combine customers, accounts, and address (include customers missing in either)
SELECT c.cid, c.cname, c.phone, a.accno, a.bal, ad.city, ad.state
FROM customers c
LEFT JOIN accounts a ON c.cid = a.mycid
LEFT JOIN address ad ON c.cid = ad.mycid;


# RIGHT OUTER JOIN
-- Matching rows + remaining in the Right side

-- Q1) Customers with accounts (include accounts without customers)
SELECT c.cid, c.cname, a.accno, a.bal
FROM customers c
RIGHT JOIN accounts a ON c.cid = a.mycid;

-- Q2) Customers with address (include addresses not linked to any customer)
SELECT c.cid, c.cname, ad.city, ad.state
FROM customers c
RIGHT JOIN address ad ON c.cid = ad.mycid;

-- Q3) Combine customers, accounts, and address (include orphan accounts or addresses)
SELECT c.cid, c.cname, c.phone, a.accno, a.bal, ad.city, ad.state
FROM customers c
RIGHT JOIN accounts a ON c.cid = a.mycid
RIGHT JOIN address ad ON c.cid = ad.mycid;


# D) FULL OUTER JOIN
-- Matching rows + remaining in the Left side + remaining in the Right side

# MySQL doesn’t support FULL OUTER JOIN directly — use UNION.

SELECT * FROM customers c
LEFT JOIN accounts a ON c.cid = a.mycid
UNION
SELECT * FROM customers c
RIGHT JOIN accounts a ON c.cid = a.mycid;

# E) JOINS with Extra Conditions

-- Q1) Customers with balance >= 15000
SELECT *
FROM customers c
INNER JOIN accounts a
ON c.cid = a.mycid
WHERE bal >= 15000;

-- Q2) Customers in Blore
SELECT *
FROM customers c
INNER JOIN address ad
ON c.cid = ad.mycid
WHERE city = 'Blore';

-- Q3) Customers in Blore or Pune with balance >=15000
SELECT *
FROM customers c
INNER JOIN accounts a ON c.cid = a.mycid AND bal >= 15000
INNER JOIN address ad ON c.cid = ad.mycid AND city IN ('Blore','Pune') ;

# F) SELF JOIN
-- Joining the table to itself 

CREATE TABLE myemployees (
    empId INT,
    empName CHAR(15),
    mgrId INT
);

INSERT INTO myemployees VALUES
(101,'sri',103),
(102,'vas',103),
(103,'sd',NULL),
(104,'ds',101),
(105,'aaa',101),
(106,'bbb',102);

SELECT * FROM myemployees;


-- Display employee and manager names
SELECT emp.empName AS "Employee", mgr.empName AS "Manager"
FROM myemployees emp
INNER JOIN myemployees mgr
ON emp.mgrId = mgr.empId;

-- Display employee and manager names
SELECT emp.empName AS "Employee", mgr.empName AS "Manager"
FROM myemployees emp
LEFT JOIN myemployees mgr
ON emp.mgrId = mgr.empId;


# G) CROSS JOIN

SELECT cid, cname, accno, bal
FROM customers c, accounts a;

SELECT  cid, cname, accno, bal
FROM customers c
CROSS JOIN  accounts a;

# Count how many employes are there for each manager.
