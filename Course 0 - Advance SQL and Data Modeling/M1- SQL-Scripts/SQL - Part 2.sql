# Create Database

CREATE DATABASE dandes_db;

-- Open the Database
USE dandes_db;

# Create the table

CREATE TABLE mystudents (
    sid INT PRIMARY KEY,
    sname CHAR(15),
    email CHAR(15),
    phone INT,
    course CHAR(10),
    fee DOUBLE
);

# display the tables
SHOW TABLES;

# describe the table
DESC mystudents;

# Insert Sample records

INSERT INTO mystudents VALUES (101, 'sri', 'sri@myjlc', 12345, 'Java', 25000);
INSERT INTO mystudents (sid, sname, email, phone) VALUES (102, 'vas', 'vas@myjlc', 54321);
INSERT INTO mystudents (sid, sname, fee) VALUES (103, 'sd', 10000);
INSERT INTO mystudents VALUES (104, 'ds', 'ds@myjlc', 98765, 'Python', 30000);
INSERT INTO mystudents VALUES (105, 'hello', 'hello@myjlc', 67890, 'SQL', 20000);
INSERT INTO mystudents VALUES (106, 'hai', 'hai@myjlc', 11223, 'ML', 40000);

# Select the data from table
SELECT * FROM mystudents;                          -- Display all records
SELECT sname, course FROM mystudents;              -- View specific columns
SELECT * FROM mystudents WHERE course = 'Python';  -- Filter records

# Update the records
UPDATE mystudents
SET email = 'sd@myjlc', phone = 9999, course = 'JavaFSD'
WHERE sid = 103;

UPDATE mystudents
SET course = 'ML'
WHERE sid = 105;

# Delete the records

DELETE FROM mystudents WHERE sid = 102;
DELETE FROM mystudents WHERE sname = 'hello';

# describe the table
DESC mystudents;

# Alter the table structure
ALTER TABLE mystudents ADD city CHAR(15);          -- Adds a new column
ALTER TABLE mystudents MODIFY sname VARCHAR(30);   -- Changes column size/type
ALTER TABLE mystudents DROP COLUMN email;          -- Removes a column

# describe the table
DESC mystudents;

SELECT * FROM mystudents;    

# Drop the table
DROP TABLE mystudents;

# truncate the table
TRUNCATE TABLE mystudents;

