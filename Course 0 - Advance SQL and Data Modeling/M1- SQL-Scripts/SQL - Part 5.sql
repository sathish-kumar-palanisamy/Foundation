# Practice Lab — Aggregate Functions

# Step 1 — Create Table
# Use the same table from previous lab — Filtering & Sorting

# Step 2 — Insert Records
# Use the same 10 records from previous lab — Filtering & Sorting

SELECT * FROM mystudents;
UPDATE mystudents set city=NULL where sid=104 OR sid=107;

# Q1) COUNT() — Count total number of rows

SELECT COUNT(*) AS total_students FROM mystudents;
	# Counts all rows in the table.

SELECT COUNT(city) AS total_cities FROM mystudents;
	# Counts non-null city entries.

SELECT  count( DISTINCT city) AS total_cities FROM mystudents;
	# Counts non-null unique city entries.
    
# Q2) SUM() — Add all balances

SELECT SUM(bal) AS total_balance FROM mystudents;
SELECT SUM(bal) AS total_balance FROM mystudents WHERE city='Blore';

	# Returns total balance across all students.

# Q3) AVG() — Find average balance

SELECT AVG(bal) AS avg_balance FROM mystudents;
# Returns average balance of all students.

# Q4) MIN() — Find minimum balance

SELECT MIN(bal) AS lowest_balance FROM mystudents;

# Q5) MAX() — Find maximum balance

SELECT MAX(bal) AS highest_balance FROM mystudents;

#  GROUP BY Clause

# Q6) Total balance per course

SELECT course, SUM(bal) AS total_balance
FROM mystudents
GROUP BY course;

# Groups students by course and calculates total balance for each course.

# Q7) Average balance per city

SELECT city, AVG(bal) AS avg_balance
FROM mystudents
GROUP BY city;

# Q8) Count students per course

SELECT course, COUNT(*) AS total_students
FROM mystudents
GROUP BY course;

# Shows how many students joined each course.

# 5.4. HAVING Clause

# Q9) Show courses with total balance > 10000

SELECT course, SUM(bal) AS total_balance
FROM mystudents
GROUP BY course
HAVING SUM(bal) > 10000;

# Displays only those courses where the total balance is above 10,000.

# Q10) Cities with average balance ≥ 8000

SELECT city, AVG(bal) AS avg_balance
FROM mystudents
GROUP BY city
HAVING AVG(bal) >= 8000 AND CITY IS NOT NULL;

# Q11) Multiple Aggregate functons and Multiple conditions

SELECT course, COUNT(*) AS total_students, SUM(bal) AS total_balance, MIN(bal) as "min_bal", MAX(bal) as max_bal
FROM mystudents
GROUP BY course;


# Q12) Multiple Aggregate functons and Multiple conditions

SELECT city, COUNT(*) AS total_students, SUM(bal) AS total_balance
FROM mystudents
GROUP BY course
HAVING COUNT(*) > 2 AND SUM(bal) > 10000;

# 5.5. Handling NULLs in Aggregates

# Q12) Compare COUNT(column) vs COUNT(*)

SELECT 
    COUNT(phone) AS valid_phones, 
    COUNT(*) AS total_records
FROM mystudents;

--  COUNT(phone) → counts only non-NULL phone numbers.
--  COUNT(*) → counts all rows in the table.

# Q13) Using COALESCE() to handle NULL values in aggregation

SELECT 
    AVG(COALESCE(bal, 0)) AS avg_balance
FROM mystudents;

--  COALESCE(bal, 0) replaces any NULL balance with 0 before averaging.
--  Useful when you want to treat missing numeric values as zero.

# Q14) Find total and average balance per course, replacing NULL balances with 0

SELECT 
    course,
    SUM(COALESCE(bal, 0)) AS total_balance,
    AVG(COALESCE(bal, 0)) AS avg_balance
FROM mystudents
GROUP BY course;

--  Ensures courses with NULL balances are still included.
--  COALESCE(bal, 0) treats missing balances as zero before aggregation.

# Q15) Count students per city, replacing missing city names with “Unknown”

SELECT 
    COALESCE(city, 'Unknown') AS city_name,
    COUNT(*) AS student_count
FROM mystudents
GROUP BY COALESCE(city, 'Unknown');

--  Groups NULL city values under “Unknown”.
--  Ensures no records are skipped due to missing city information.

