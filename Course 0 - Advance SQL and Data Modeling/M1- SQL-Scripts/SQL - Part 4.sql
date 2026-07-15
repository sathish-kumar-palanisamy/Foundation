# Practice Lab — Filtering and Sorting
# Open the Database
use dandes_db;

drop table mystudents;

# Step 1 — Create Table
CREATE TABLE mystudents (
    sid INT PRIMARY KEY,
    sname VARCHAR(15),
    email VARCHAR(15),
    phone BIGINT,
    city VARCHAR(15),
    course VARCHAR(15),
    bal DOUBLE
);

# Step 2 — Insert Records
INSERT INTO mystudents VALUES
(101,'Sri','sri@jlc',123456,'Blore','Java',9000),
(102,'Vas','Vas@jlc',654321,'Blore','Java',15000),
(103,'ds','ds@jlc',1234,'Blore','DevOps',3000),
(104,'sd','sd@jlc',4321,'Hyd','AWS',5000),
(105,'hello','hello@jlc',5555,'Delhi','Java',8000),
(106,'hai','hai@jlc',9999,'Blore','AWS',6000),
(107,'aaa','aaa@jlc',1111,'Pune','DevOps',22000),
(108,'bbb','bbb@jlc',2222,'Delhi','Java',7000),
(109,'ccc','ccc@jlc',3333,'Blore','Java',20000),
(110,'ddd','ddd@jlc',4444,'Hyd','Python',5000);

#Common Query Examples

# Q1) Display full info of all students
SELECT * 
FROM mystudents;

# Q2) Display name, phone, and balance of all students
SELECT sname, phone, bal FROM mystudents;

# Q3) Display name and course of all students
SELECT sname, course FROM mystudents;

# Q4) Display student whose sid = 105
SELECT * 
FROM mystudents
WHERE sid = 105;

# Q5) Display students from Bangalore
SELECT * 
FROM mystudents
WHERE city = 'Blore';

# Q6) Students staying in Hyd or Blore
SELECT * 
FROM mystudents
WHERE city = 'Blore' OR city = 'Hyd';

-- or

SELECT * 
FROM mystudents
WHERE city IN ('Blore','Hyd');

# Q7) Students staying in Hyd, Delhi, or Pune
SELECT * 
FROM mystudents
WHERE city IN ('Hyd','Delhi','Pune');

# Q8) Students NOT staying in Blore or Hyd
SELECT * 
FROM mystudents
WHERE city NOT IN ('Blore','Hyd');

# Q9) Students whose balance > 15000
SELECT * 
FROM mystudents
WHERE bal >= 15000;

# Q10) Students whose balance ≤ 15000
SELECT * 
FROM mystudents
WHERE bal <= 15000;

# Q11) Students whose balance is between 8000 and 20000
SELECT * 
FROM mystudents
WHERE bal BETWEEN 8000 AND 20000;

# Q12) Students whose balance > 8000 and < 20000
SELECT * FROM mystudents
WHERE bal > 8000 AND bal < 20000;

# Q13) Students whose balance ≤ 8000 or ≥ 20000
SELECT * FROM mystudents
WHERE bal <= 8000 OR bal >= 20000;

# Q14) Students whose balance is NOT between 8000 and 20000
SELECT * 
FROM mystudents
WHERE bal NOT BETWEEN 8000 AND 20000;

# Q15) Students whose balance ≥ 15000 and city = 'Blore'
SELECT * 
FROM mystudents
WHERE bal >= 15000 AND city = 'Blore';

# Q16) Students whose balance ≥ 5000, city = 'Blore', and course = 'AWS'
SELECT * 
FROM mystudents
WHERE bal >= 5000 AND city = 'Blore' AND course = 'AWS';

# Q17) Students who joined Java, AWS, or Python
SELECT * 
FROM mystudents
WHERE course IN ('Java','AWS','Python');

# Q18) Bangalore students who joined Java, AWS, or Python
SELECT * 
FROM mystudents
WHERE city = 'Blore' AND course IN ('Java','AWS','Python');

# Q19) Students from Blore or Delhi, joined Java/AWS, and balance between 8000–20000
SELECT * 
FROM mystudents
WHERE course IN ('Java','AWS')
  AND city IN ('Blore','Delhi')
  AND bal BETWEEN 8000 AND 20000;

# 4.5. ORDER BY Clause

# Q20) Display all students sorted by name (ascending)
SELECT * 
FROM mystudents
ORDER BY sname;

# Default order is ascending (A → Z).

# Q21) Display all students sorted by balance (descending)
SELECT * 
FROM mystudents
ORDER BY bal DESC;

# Highest balance first.

# Q22) Display all students sorted by city (ascending) and balance (descending)
SELECT * 
FROM mystudents
ORDER BY city ASC, bal DESC;

# Within each city, students appear in descending order of balance.

# Q23) Display all students sorted by course (ascending) and name (ascending)
SELECT * 
FROM mystudents
ORDER BY course, sname;

# Groups students by course and sorts alphabetically by name.

# Q24) Display all students sorted by course (ascending) and name (ascending) and bal (descending)
SELECT * 
FROM mystudents
ORDER BY course ASC, city ASC, bal DESC;

