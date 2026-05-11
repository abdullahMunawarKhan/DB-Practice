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
      GREATER THAN 200000
   ================================================= */

SELECT
department,
SUM(salary) AS total_salary
FROM Employee
GROUP BY department
HAVING SUM(salary) > 200000;


/* =================================================
   2. DEPARTMENT-WISE AVERAGE SALARY
      MORE THAN 40000
   ================================================= */

SELECT
department,
AVG(salary) AS average_salary
FROM Employee
GROUP BY department
HAVING AVG(salary) > 40000;


/* =================================================
   3. CITY-WISE NUMBER OF EMPLOYEES
   ================================================= */

SELECT
city,
COUNT(*) AS employee_count
FROM Employee
GROUP BY city;


/* =================================================
   4. DEPARTMENT-WISE MAXIMUM SALARY
   ================================================= */

SELECT
department,
MAX(salary) AS maximum_salary
FROM Employee
GROUP BY department;


/* =================================================
   5. CITY-WISE AVERAGE SALARY
   ================================================= */

SELECT
city,
AVG(salary) AS average_salary
FROM Employee
GROUP BY city;


/* =================================================
   6. DEPARTMENT-WISE EMPLOYEE COUNT
      WHERE COUNT > 3
   ================================================= */

SELECT
department,
COUNT(*) AS employee_count
FROM Employee
GROUP BY department
HAVING COUNT(*) > 3;


/* =================================================
   7. CITY-WISE EMPLOYEE COUNT
      IN ASCENDING ORDER
   ================================================= */

SELECT
city,
COUNT(*) AS employee_count
FROM Employee
GROUP BY city
ORDER BY employee_count ASC;