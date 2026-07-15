# a) NOT NULL Constraint

DROP TABLE mycustomers1;
CREATE TABLE mycustomers1 (
    cid INT NOT NULL,
    cname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL,
    phone INT,
    city CHAR(15)
);


INSERT INTO mycustomers1(cid) VALUES(101);  
	-- ❌ Error (cname & email cannot be NULL)
    
INSERT INTO mycustomers1(cid,cname,email) VALUES(101,'sri','sri@myjlc.com'); 
	-- ✅ OK

SELECT * FROM mycustomers1;

# UNIQUE Constraint
DROP TABLE mycustomers2;

CREATE TABLE mycustomers2 (
    cid INT NOT NULL UNIQUE,
    cname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT UNIQUE,
    city CHAR(15)
);

INSERT INTO mycustomers2 VALUES(101,'sri','sri@myjlc.com',12345,'Blore'); 
		-- ✅ OK
        
INSERT INTO mycustomers2 VALUES(102,'sd','sri@myjlc.com',54321,'Blore');  
		-- ❌ Error (duplicate email)
        
INSERT INTO mycustomers2 VALUES(103,'ds','ds@myjlc.com',NULL,'Blore');   
		-- ✅ OK
        
INSERT INTO mycustomers2 VALUES(104,'ds','sri@da.com',NULL,'Blore');   
		-- ✅ OK
        
# PRIMARY KEY Constraint

# Simple Primary Key
DROP TABLE mycustomers3;

CREATE TABLE mycustomers3 (
    cid INT PRIMARY KEY,
    cname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT NOT NULL UNIQUE,
    city CHAR(15)
);


INSERT INTO mycustomers3 VALUES(101,'sri','sri@myjlc.com',12345,'Blore');

SELECT * FROM mycustomers3 WHERE cid = 101;

# Composite Primary Key

CREATE TABLE students (
    bid CHAR(3) ,
    sid INT ,
    sname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT NOT NULL UNIQUE,
    course CHAR(15),
    PRIMARY KEY (bid, sid)
);


INSERT INTO students VALUES('B1',101,'sri','sri@myjlc.com',111,'Java');
INSERT INTO students VALUES('B1',102,'sd','sd@myjlc.com',222,'Java');
SELECT * FROM students WHERE bid='B1' AND sid=101;

# FOREIGN KEY Constraint

CREATE TABLE mycustomers (
    cid INT PRIMARY KEY,
    cname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT UNIQUE,
    city CHAR(15)
);

CREATE TABLE myaccounts (
    mycid INT,
    accno INT PRIMARY KEY,
    atype CHAR(15) NOT NULL,
    branch CHAR(15),
    bal DOUBLE,
    FOREIGN KEY (mycid) REFERENCES mycustomers(cid)
);

CREATE TABLE mytransactions (
    myaccno INT,
    txNumber INT PRIMARY KEY,
    txDate DATE NOT NULL,
    amount DOUBLE,
    txType CHAR(2),
    FOREIGN KEY (myaccno) REFERENCES myaccounts(accno)
);

INSERT INTO mycustomers VALUES(101,'sri','sri@jlc',12345,'Blore');
INSERT INTO myaccounts VALUES(101,555,'SA','BTM',25000);
INSERT INTO mytransactions VALUES(555,1,CURDATE(),2000,'Cr');

# DEFAULT Constraint

CREATE TABLE students1 (
    sid INT PRIMARY KEY,
    sname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT UNIQUE,
    course CHAR(15) DEFAULT 'Java',
    city CHAR(15) DEFAULT 'Blore'
);


INSERT INTO students1(sid,sname,email,phone) VALUES(101,'sri','sri@jlc',123);
	-- course = 'Java' and city = 'Blore' are auto-filled

SELECT * FROM students1;

# CHECK Constraint

CREATE TABLE students2 (
    sid INT PRIMARY KEY,
    sname CHAR(15) NOT NULL,
    email CHAR(15) NOT NULL UNIQUE,
    phone INT UNIQUE,
    course CHAR(15) DEFAULT 'Java',
    totalfee DOUBLE CHECK (totalfee >= 25000)
);


INSERT INTO students2 VALUES(101,'sri','sri@jlc',123,'Java',20000);  
		-- ❌ Error (fee < 25000)
        
INSERT INTO students2 VALUES(102,'sd','sd@jlc',456,'Java',30000);    
		-- ✅ OK

# AUTO INCREMENT 

CREATE TABLE mystudents_auto (
    sid INT PRIMARY KEY AUTO_INCREMENT,
    sname CHAR(15) NOT NULL,
    email CHAR(30) NOT NULL UNIQUE,
    phone INT UNIQUE,
    course CHAR(15) DEFAULT 'Java'
);

INSERT INTO mystudents_auto (sname, email, phone, course)
VALUES ('Srinivas', 'sri@da.com', 12345, 'ML');

INSERT INTO mystudents_auto (sname, email, phone, course)
VALUES ('Hello', 'hello@da.com', 67890, 'SQL');

INSERT INTO mystudents_auto (sname, email, phone)
VALUES ('Hello', 'vas@da.com', 123);

INSERT INTO mystudents_auto 
VALUES (101, 'abc', 'abc@da.com', 5566, "ML");

SELECT * 
FROM mystudents_auto;


