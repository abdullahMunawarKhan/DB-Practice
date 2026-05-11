/* =========================
   CREATE EMPLOYEE TABLE
   WITH CONSTRAINTS
   ========================= */

CREATE TABLE Employees (
    EMPLOYEE_ID NUMBER(6) PRIMARY KEY,
    FIRST_NAME VARCHAR2(20),
    LAST_NAME VARCHAR2(25) NOT NULL,
    EMAIL VARCHAR2(25) NOT NULL UNIQUE,
    PHONE_NUMBER VARCHAR2(20),
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR2(10) NOT NULL,
    SALARY NUMBER(8,2),
    COMMISSION_PCT NUMBER(2,2),
    MANAGER_ID NUMBER(6),
    DEPARTMENT_ID NUMBER(4)
);


/* =========================
   INSERT SAMPLE RECORDS
   ========================= */

INSERT INTO Employees
VALUES
(101, 'Amit', 'Sharma', 'AMIT',
'9876543210',
TO_DATE('01-01-2023','DD-MM-YYYY'),
'IT_PROG',
50000,
NULL,
201,
10);

INSERT INTO Employees
VALUES
(102, 'Neha', 'Patil', 'NEHA',
'9876543211',
TO_DATE('15-02-2023','DD-MM-YYYY'),
'HR_REP',
40000,
NULL,
202,
20);

INSERT INTO Employees
VALUES
(103, 'Rohit', 'Verma', 'ROHIT',
'9876543212',
TO_DATE('20-03-2023','DD-MM-YYYY'),
'IT_PROG',
60000,
NULL,
201,
10);

INSERT INTO Employees
VALUES
(104, 'Karan', 'Joshi', 'KARAN',
'9876543213',
TO_DATE('10-04-2023','DD-MM-YYYY'),
'FIN_ACC',
35000,
NULL,
203,
30);

INSERT INTO Employees
VALUES
(105, 'Seema', 'Kulkarni', 'SEEMA',
'9876543214',
TO_DATE('15-05-2023','DD-MM-YYYY'),
'HR_REP',
45000,
NULL,
202,
20);

COMMIT;


/* =================================================
   1. HIGHEST, LOWEST, SUM, AVERAGE SALARY
   ================================================= */

SELECT
MAX(SALARY) AS HIGHEST_SALARY,
MIN(SALARY) AS LOWEST_SALARY,
SUM(SALARY) AS TOTAL_SALARY,
AVG(SALARY) AS AVERAGE_SALARY
FROM Employees;


/* =================================================
   2. NUMBER OF PEOPLE
      HAVING SAME JOB
   ================================================= */

SELECT
JOB_ID,
COUNT(*) AS TOTAL_EMPLOYEES
FROM Employees
GROUP BY JOB_ID;


/* =================================================
   3. MANAGERS WITHOUT LISTING THEM
   ================================================= */

SELECT DISTINCT MANAGER_ID
FROM Employees
WHERE MANAGER_ID IS NOT NULL;


/* =================================================
   4. DIFFERENCE BETWEEN
      HIGHEST AND LOWEST SALARY
   ================================================= */

SELECT
MAX(SALARY) - MIN(SALARY) AS DIFFERENCE
FROM Employees;


/* =================================================
   5. MANAGER NUMBER AND
      LOWEST EMPLOYEE SALARY
   ================================================= */

SELECT
MANAGER_ID,
MIN(SALARY) AS LOWEST_SALARY
FROM Employees
GROUP BY MANAGER_ID;