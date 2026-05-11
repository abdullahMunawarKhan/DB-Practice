/* =========================
   CREATE EMPLOYEE TABLE
   ========================= */

CREATE TABLE Employee (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50) NOT NULL,
    department VARCHAR2(50),
    city VARCHAR2(50),
    salary NUMBER(10,2)
);


/* =========================
   INSERT SAMPLE RECORDS
   ========================= */

INSERT INTO Employee VALUES (101, 'Amit', 'IT', 'Pune', 70000);
INSERT INTO Employee VALUES (102, 'Neha', 'HR', 'Mumbai', 45000);
INSERT INTO Employee VALUES (103, 'Rohit', 'IT', 'Pune', 65000);
INSERT INTO Employee VALUES (104, 'Seema', 'Finance', 'Delhi', 55000);
INSERT INTO Employee VALUES (105, 'Karan', 'IT', 'Mumbai', 80000);
INSERT INTO Employee VALUES (106, 'Deepa', 'HR', 'Pune', 40000);
INSERT INTO Employee VALUES (107, 'Aarti', 'Finance', 'Delhi', 60000);
INSERT INTO Employee VALUES (108, 'Vikas', 'Sales', 'Mumbai', 50000);
INSERT INTO Employee VALUES (109, 'Pooja', 'Sales', 'Pune', 52000);
INSERT INTO Employee VALUES (110, 'Meena', 'IT', 'Pune', 90000);

COMMIT;


/* =================================================
   1. DEPARTMENT-WISE TOTAL SALARY
   ================================================= */

SELECT
department,
SUM(salary) AS total_salary
FROM Employee
GROUP BY department;


/* =================================================
   2. DEPARTMENT-WISE AVERAGE SALARY
   ================================================= */

SELECT
department,
AVG(salary) AS average_salary
FROM Employee
GROUP BY department;


/* =================================================
   3. CITY-WISE EMPLOYEE COUNT
      GREATER THAN 3
   ================================================= */

SELECT
city,
COUNT(*) AS employee_count
FROM Employee
GROUP BY city
HAVING COUNT(*) > 3;


/* =================================================
   4. DEPARTMENT-WISE MAXIMUM SALARY
      ABOVE 60000
   ================================================= */

SELECT
department,
MAX(salary) AS maximum_salary
FROM Employee
GROUP BY department
HAVING MAX(salary) > 60000;


/* =================================================
   5. DEPARTMENT AND CITY-WISE
      TOTAL SALARY
   ================================================= */

SELECT
department,
city,
SUM(salary) AS total_salary
FROM Employee
GROUP BY department, city;


/* =================================================
   6. DEPARTMENTS HAVING
      MORE THAN ONE EMPLOYEE
   ================================================= */

SELECT
department,
COUNT(*) AS employee_count
FROM Employee
GROUP BY department
HAVING COUNT(*) > 1;


/* =================================================
   7. CITY-WISE EMPLOYEE COUNT
      IN DESCENDING ORDER
   ================================================= */

SELECT
city,
COUNT(*) AS employee_count
FROM Employee
GROUP BY city
ORDER BY employee_count DESC;