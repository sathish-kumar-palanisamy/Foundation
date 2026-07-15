# Practice Lab – Set Operations

#Step 1: Create Tables

CREATE TABLE students1 (
    sid INT,
    sname CHAR(15),
    course CHAR(15)
);

CREATE TABLE students2 (
    sid INT,
    sname CHAR(15),
    course CHAR(15)
);

# Step 2: Insert Sample Records

INSERT INTO students1 VALUES
(101, 'Srinivas', 'Java'),
(102, 'Vas', 'Python'),
(103, 'Sd', 'ML'),
(104, 'Ds', 'SQL');

INSERT INTO students2 VALUES
(103, 'Sd', 'ML'),
(104, 'Ds', 'SQL'),
(105, 'Hello', 'Python'),
(106, 'Hai', 'AI');

# A) UNION

SELECT sid, sname, course FROM students1
UNION
SELECT sid, sname,  course FROM students2;


# B) UNION ALL

SELECT sid, sname, course FROM students1
UNION ALL
SELECT sid, sname, course FROM students2;


# C) INTERSECT

SELECT sid,sname, course FROM students1
INTERSECT
SELECT sid,sname, course FROM students2;

# ️ Note: MySQL doesn’t support INTERSECT directly in all the vesrions.
# Use an INNER JOIN alternative:

SELECT a.sname, a.course
FROM students1 a
INNER JOIN students2 b
ON a.sname = b.sname AND a.course = b.course;

# D) EXCEPT / MINUS

SELECT sid, sname, course FROM students1
EXCEPT
SELECT sid, sname, course FROM students2;

#  MySQL doesn’t support EXCEPT or MINUS directly.
# You can simulate it using a LEFT JOIN and WHERE IS NULL:

SELECT a.sid, a.sname, a.course
FROM students1 a
LEFT JOIN students1 b
ON a.sname = b.sname AND a.course = b.course;


# 8.5. ORDER BY with Set Operations

SELECT sname, course FROM students1
UNION
SELECT sname, course FROM students2
ORDER BY sname ASC;
