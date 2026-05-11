/* =================================================
   SET 32
   SQL QUERIES
   ================================================= */

/* CREATE TABLES */

CREATE TABLE Emp (
    emp_id NUMBER PRIMARY KEY,
    ename VARCHAR2(30),
    street VARCHAR2(30),
    city VARCHAR2(30)
);

CREATE TABLE works (
    emp_id NUMBER,
    cid NUMBER,
    ename VARCHAR2(30),
    cname VARCHAR2(30),
    sal NUMBER(10,2)
);

CREATE TABLE Company (
    c_id NUMBER PRIMARY KEY,
    cname VARCHAR2(30),
    city VARCHAR2(30)
);

CREATE TABLE Manager (
    mgr_id NUMBER PRIMARY KEY,
    mgrname VARCHAR2(30)
);


/* =================================================
   INSERT SAMPLE RECORDS
   ================================================= */

INSERT INTO Company VALUES (1, 'ABC', 'Mumbai');
INSERT INTO Company VALUES (2, 'Bosch', 'Pune');
INSERT INTO Company VALUES (3, 'SBC Company', 'Delhi');

INSERT INTO works VALUES (101, 1, 'Amit', 'ABC', 40000);
INSERT INTO works VALUES (102, 2, 'Neha', 'Bosch', 35000);
INSERT INTO works VALUES (103, 3, 'Rohit', 'SBC Company', 25000);

INSERT INTO Manager VALUES (1, 'Raj');
INSERT INTO Manager VALUES (2, 'Kiran');

COMMIT;


/* =================================================
   i. MODIFY DATABASE
   ABC COMPANY NOW IN PUNE
   ================================================= */

UPDATE Company
SET city = 'Pune'
WHERE cname = 'ABC';

COMMIT;


/* =================================================
   ii. GIVE 10% RAISE TO MANAGERS
   IF SALARY > 20000 GIVE ONLY 3%
   ================================================= */

UPDATE works
SET sal =
(
    CASE
        WHEN sal > 20000 THEN sal + (sal * 0.03)
        ELSE sal + (sal * 0.10)
    END
);

COMMIT;


/* =================================================
   iii. FIND ALL EMPLOYEES
   WORKING IN BOSCH, PUNE
   ================================================= */

SELECT *
FROM works
WHERE cname = 'Bosch';


/* =================================================
   iv. DELETE WORKS RECORDS
   FOR SBC COMPANY
   WHERE SALARY > 30000
   ================================================= */

DELETE FROM works
WHERE cname = 'SBC Company'
AND sal > 30000;

COMMIT;