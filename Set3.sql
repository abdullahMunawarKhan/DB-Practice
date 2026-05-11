/* =========================
   CREATE DEPARTMENT TABLE
   ========================= */

CREATE TABLE Department (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50),
    location VARCHAR2(50)
);


/* =========================
   CREATE EMPLOYEE TABLE
   ========================= */

CREATE TABLE Employee (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50),
    city VARCHAR2(50),
    salary NUMBER(10,2),
    department NUMBER,

    FOREIGN KEY (department)
    REFERENCES Department(dept_id)
);


/* =========================
   INSERT INTO DEPARTMENT
   ========================= */

INSERT INTO Department VALUES (1, 'IT', 'Pune');
INSERT INTO Department VALUES (2, 'HR', 'Mumbai');
INSERT INTO Department VALUES (3, 'Finance', 'Delhi');
INSERT INTO Department VALUES (4, 'Sales', 'Nashik');
INSERT INTO Department VALUES (5, 'Marketing', 'Chennai');
INSERT INTO Department VALUES (6, 'Support', 'Nagpur');
INSERT INTO Department VALUES (7, 'Admin', 'Aurangabad');
INSERT INTO Department VALUES (8, 'Testing', 'Hyderabad');
INSERT INTO Department VALUES (9, 'Security', 'Bangalore');
INSERT INTO Department VALUES (10, 'Research', 'Pune');


/* =========================
   INSERT INTO EMPLOYEE
   ========================= */

INSERT INTO Employee VALUES (101, 'Ramesh', 'Pune', 50000, 1);
INSERT INTO Employee VALUES (102, 'Suresh', 'Mumbai', 45000, 2);
INSERT INTO Employee VALUES (103, 'Neeta', 'Delhi', 60000, 3);
INSERT INTO Employee VALUES (104, 'Seema', 'Nashik', 55000, 4);
INSERT INTO Employee VALUES (105, 'Amit', 'Chennai', 40000, 5);
INSERT INTO Employee VALUES (106, 'Deepak', 'Nagpur', 47000, 6);
INSERT INTO Employee VALUES (107, 'Rekha', 'Aurangabad', 52000, 7);
INSERT INTO Employee VALUES (108, 'Meena', 'Hyderabad', 49000, 8);
INSERT INTO Employee VALUES (109, 'Tejas', 'Bangalore', 61000, 9);
INSERT INTO Employee VALUES (110, 'Ketan', 'Pune', 58000, 10);

COMMIT;


/* =========================
   1. DISPLAY SCHEMA
   ========================= */

DESC Department;

DESC Employee;


/* =========================
   2. DISPLAY ALL RECORDS
   ========================= */

SELECT * FROM Department;

SELECT * FROM Employee;


/* =========================
   3. INSERT NEW DEPARTMENT
   ========================= */

INSERT INTO Department
VALUES (11, 'Operations', 'Kolhapur');

COMMIT;


/* =========================
   4. INSERT EMPLOYEE
   WITHOUT SALARY
   ========================= */

INSERT INTO Employee
(emp_id, emp_name, city, department)
VALUES
(111, 'Rohit', 'Pune', 1);

COMMIT;


/* =========================
   5. UPDATE SALARY
   BY 20%
   ========================= */

UPDATE Employee
SET salary = salary + (salary * 0.20);

COMMIT;


/* =========================
   6. EMPLOYEE NAME AND
   ANNUAL SALARY
   SECOND LETTER = 'e'
   ========================= */

SELECT emp_name,
       salary * 12 AS annual_salary
FROM Employee
WHERE emp_name LIKE '_e%';


/* =========================
   7. UPDATE CITY TO PUNE
   FOR IT DEPARTMENT
   ========================= */

UPDATE Employee
SET city = 'Pune'
WHERE department =
(
    SELECT dept_id
    FROM Department
    WHERE dept_name = 'IT'
);

COMMIT;