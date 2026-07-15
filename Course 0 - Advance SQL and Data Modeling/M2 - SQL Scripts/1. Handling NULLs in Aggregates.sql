# 1. Handling NULLs in Aggregates

# 1.1. Practice Lab – Handling NULLs in Aggregates

USE dandes_db;

# Step 1: Create Table

CREATE TABLE mystudents (
    sid INT PRIMARY KEY,
    sname VARCHAR(20),
    email VARCHAR(30),
    phone BIGINT,
    course VARCHAR(20),
    bal DECIMAL(10,2)
);

# Step 2: Insert Sample Records (with NULLs)

INSERT INTO mystudents VALUES
(101, 'sri',   'sri@da.com',    9991112222, 'SQL',     12000),
(102, 'sd',    'sd@da.com',     NULL,       'SQL',     15000),
(103, 'ds',    'ds@da.com',     8885554444, 'Python',  NULL),
(104, 'vas',   'vas@da.com',    7776663333, 'Python',  8000),
(105, 'hello', 'hello@da.com',  NULL,       'AI/ML',  10000),
(106, 'hai',   'hai@da.com',    9990001111, 'AI/ML',   NULL),
(107, 'aaa',   'aaa@da.com',    8880001111, 'DL',     20000),
(108, 'bbb',   'bbb@da.com',    NULL,       'DL',         0),
(109, 'ccc',   'ccc@da.com',    9995556666, NULL,      NULL),
(110, 'ddd',   'ddd@da.com',   12345, NULL,      NULL);


SELECT * FROM mystudents;

-- Q1) COUNT(column) vs COUNT(*)

SELECT 
    COUNT(phone) AS valid_phones,
    COUNT(*) AS total_records
FROM mystudents;


# COUNT(phone) → counts only non-NULL phones.
# COUNT(*) → counts every row.

-- Q2) Ignoring vs Replacing NULL in AVG

SELECT 
    AVG(bal) AS avg_balance1,
    AVG(COALESCE(bal, 0)) AS avg_balance2
FROM mystudents;


# COALESCE(bal,0) lets you decide how to treat missing balances.

-- Q3) Total & Average Balance per Course

SELECT 
    course,
    SUM(COALESCE(bal, 0)) AS total_balance,
    AVG(COALESCE(bal, 0)) AS avg_balance
FROM mystudents
GROUP BY course;


# Includes courses even with NULL or zero balances.
# Avoids skipping students with missing data.

-- Q4) Group by Course and Handle Missing Course as ‘Unknown’

SELECT 
    COALESCE(course, 'Unknown') AS course_name,
    COUNT(*) AS student_count
FROM mystudents
GROUP BY COALESCE(course, 'Unknown');


# Groups NULL courses under “Unknown”.
# Ensures every student is counted.

-- Q5) Count Students by Phone Availability

SELECT 
    CASE 
        WHEN phone IS NULL THEN 'No Phone'
        ELSE 'Has Phone'
    END AS phone_status,
    COUNT(*) AS student_count
FROM mystudents
GROUP BY phone_status;

# Shows how many students have or don’t have phone numbers.

-- Q6) Find Highest and Lowest Balance per Course

SELECT 
    course,
    MAX(COALESCE(bal,0)) AS max_balance,
    MIN(COALESCE(bal,0)) AS min_balance
FROM mystudents
GROUP BY course;


# Replaces NULLs with 0 before comparison.
# Ensures every course is represented even if all balances are NULL.

-- Q7) Percentage of Students with Phone per Course

SELECT 
    course,
    ROUND( (COUNT(phone) / COUNT(*)) * 100 , 2) AS percent_with_phone
FROM mystudents
GROUP BY course;

# Uses COUNT(phone) to exclude NULLs and calculates phone-availability ratio.

SELECT 
    COALESCE(course, 'Unknown') AS course,
    ROUND( (COUNT(phone) / COUNT(*)) * 100 , 2) AS percent_with_phone
FROM mystudents
GROUP BY COALESCE(course, 'Unknown');

