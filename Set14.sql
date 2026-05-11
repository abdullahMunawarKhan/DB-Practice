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

INSERT INTO Departments VALUES (10, 'SALES', 101, 1001);
INSERT INTO Departments VALUES (20, 'HR', 102, 1002);
INSERT INTO Departments VALUES (30, 'IT', 103, 1003);
INSERT INTO Departments VALUES (40, 'FINANCE', 104, 1004);

COMMIT;


/* =================================================
   INSERT INTO EMPLOYEES
   ================================================= */

INSERT INTO Employees
VALUES
(101, 'Amit', 'Sharma', 'AMIT',
'9876543210',
TO_DATE('01-01-2022','DD-MM-YYYY'),
'SALESMAN',
3000,
500,
201,
10);

INSERT INTO Employees
VALUES
(102, 'Neha', 'Patil', 'NEHA',
'9876543211',
TO_DATE('10-02-2022','DD-MM-YYYY'),
'CLERK',
2000,
NULL,
201,
20);

INSERT INTO Employees
VALUES
(103, 'Rohit', 'Verma', 'ROHIT',
'9876543212',
TO_DATE('15-03-2022','DD-MM-YYYY'),
'MANAGER',
5000,
NULL,
NULL,
30);

INSERT INTO Employees
VALUES
(104, 'Seema', 'Joshi', 'SEEMA',
'9876543213',
TO_DATE('20-04-2022','DD-MM-YYYY'),
'CLERK',
2500,
NULL,
201,
10);

COMMIT;


/* =================================================
   1. DISPLAY JOB, MGR, SAL, COMM, DNAME
   FOR SALESMAN
   ================================================= */

SELECT
E.JOB_ID,
E.MANAGER_ID,
E.SALARY,
E.COMMISSION_PCT,
D.DEPARTMENT_NAME
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE E.JOB_ID = 'SALESMAN';


/* =================================================
   2. EMPLOYEES WORKING IN PUNE
   DISPLAY ENAME, JOB, DEPTNO, DNAME
   ================================================= */

/* Assuming LOCATION_ID 1001 = Pune */

SELECT
E.FIRST_NAME,
E.JOB_ID,
E.DEPARTMENT_ID,
D.DEPARTMENT_NAME
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE D.LOCATION_ID = 1001;


/* =================================================
   3. DISPLAY ENAME, DNAME OF ALL EMPLOYEES
   INCLUDING DEPARTMENTS WITH NO EMPLOYEES
   ================================================= */

SELECT
E.FIRST_NAME,
D.DEPARTMENT_NAME
FROM Employees E
RIGHT OUTER JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;


/* =================================================
   4. DISPLAY ENAME, DNAME OF ALL EMPLOYEES
   INCLUDING DEPARTMENTS WITH NO EMPLOYEES
   ================================================= */

SELECT
E.FIRST_NAME,
D.DEPARTMENT_NAME
FROM Employees E
FULL OUTER JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;


/* =================================================
   5. DISPLAY EMPNO, ENAME, LOC
   OF EMPLOYEES WORKING AS CLERK
   ================================================= */

SELECT
E.EMPLOYEE_ID,
E.FIRST_NAME,
D.LOCATION_ID
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE E.JOB_ID = 'CLERK';