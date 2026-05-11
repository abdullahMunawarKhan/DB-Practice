/* =================================================
   CREATE DEPARTMENTS TABLE
   ================================================= */

CREATE TABLE Departments (
    DEPARTMENT_ID NUMBER(4) PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR2(30) NOT NULL,
    MANAGER_ID NUMBER(6),
    LOCATION_ID NUMBER(4)
);


/* =================================================
   CREATE EMPLOYEES TABLE
   ================================================= */

CREATE TABLE Employees (
    EMPLOYEE_ID NUMBER(6) PRIMARY KEY,
    FIRST_NAME VARCHAR2(20),
    LAST_NAME VARCHAR2(25) NOT NULL,
    EMAIL VARCHAR2(25) NOT NULL,
    PHONE_NUMBER VARCHAR2(20),
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR2(10) NOT NULL,
    SALARY NUMBER(8,2),
    COMMISSION_PCT NUMBER(2,2),
    MANAGER_ID NUMBER(6),
    DEPARTMENT_ID NUMBER(4),

    FOREIGN KEY (DEPARTMENT_ID)
    REFERENCES Departments(DEPARTMENT_ID)
);


/* =================================================
   INSERT INTO DEPARTMENTS
   ================================================= */

INSERT INTO Departments
VALUES (10, 'SALES', 101, 1001);

INSERT INTO Departments
VALUES (20, 'HR', 102, 1002);

INSERT INTO Departments
VALUES (30, 'IT', 103, 1003);

INSERT INTO Departments
VALUES (40, 'FINANCE', 104, 1004);


/* =================================================
   INSERT INTO EMPLOYEES
   ================================================= */

INSERT INTO Employees
VALUES
(101, 'John', 'King', 'KING',
'9876543210',
TO_DATE('01-01-2022','DD-MM-YYYY'),
'MANAGER',
60000,
NULL,
NULL,
10);

INSERT INTO Employees
VALUES
(102, 'Amit', 'Sharma', 'AMIT',
'9876543211',
TO_DATE('10-02-2022','DD-MM-YYYY'),
'SALESMAN',
30000,
500,
101,
10);

INSERT INTO Employees
VALUES
(103, 'Neha', 'Patil', 'NEHA',
'9876543212',
TO_DATE('15-03-2022','DD-MM-YYYY'),
'CLERK',
25000,
NULL,
101,
20);

INSERT INTO Employees
VALUES
(104, 'Rohit', 'Verma', 'ROHIT',
'9876543213',
TO_DATE('20-04-2022','DD-MM-YYYY'),
'SALESMAN',
35000,
700,
101,
10);

COMMIT;


/* =================================================
   1. DISPLAY EMPNO, ENAME, SAL, DNAME, LOC
   USING NATURAL JOIN
   ================================================= */

SELECT
EMPLOYEE_ID,
FIRST_NAME,
SALARY,
DEPARTMENT_NAME,
LOCATION_ID
FROM Employees
NATURAL JOIN Departments;


/* =================================================
   2. DISPLAY JOB, MGR, SAL, COMM, DNAME
   FOR SALESMAN
   ================================================= */

SELECT
JOB_ID,
MANAGER_ID,
SALARY,
COMMISSION_PCT,
DEPARTMENT_NAME
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE JOB_ID = 'SALESMAN';


/* =================================================
   3. EMPLOYEES WORKING IN DALLAS
   DISPLAY ENAME, JOB, DEPTNO, DNAME
   ================================================= */

/* Assuming LOCATION_ID 1001 = DALLAS */

SELECT
FIRST_NAME,
JOB_ID,
E.DEPARTMENT_ID,
DEPARTMENT_NAME
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE LOCATION_ID = 1001;


/* =================================================
   4. DISPLAY ALL EMPLOYEES INCLUDING KING
   ORDER BY EMPLOYEE NUMBER
   ================================================= */

SELECT
EMPLOYEE_ID,
FIRST_NAME,
JOB_ID,
MANAGER_ID,
SALARY
FROM Employees
ORDER BY EMPLOYEE_ID;