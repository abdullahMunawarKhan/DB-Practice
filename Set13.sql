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
   CREATE SALGRADE TABLE
   ================================================= */

CREATE TABLE SALGRADE (
    GRADE NUMBER,
    LOSAL NUMBER,
    HISAL NUMBER
);


/* =================================================
   INSERT INTO DEPARTMENTS
   ================================================= */

INSERT INTO Departments VALUES (10, 'SALES', 101, 1001);
INSERT INTO Departments VALUES (20, 'HR', 102, 1002);
INSERT INTO Departments VALUES (30, 'IT', 103, 1003);


/* =================================================
   INSERT INTO EMPLOYEES
   ================================================= */

INSERT INTO Employees
VALUES
(101, 'Amit', 'Sharma', 'AMIT',
'9876543210',
TO_DATE('01-01-2022','DD-MM-YYYY'),
'MANAGER',
5000,
NULL,
NULL,
10);

INSERT INTO Employees
VALUES
(102, 'Neha', 'Patil', 'NEHA',
'9876543211',
TO_DATE('10-02-2022','DD-MM-YYYY'),
'CLERK',
2500,
NULL,
101,
20);

INSERT INTO Employees
VALUES
(103, 'Rohit', 'Verma', 'ROHIT',
'9876543212',
TO_DATE('15-03-2022','DD-MM-YYYY'),
'ANALYST',
3500,
NULL,
101,
30);

INSERT INTO Employees
VALUES
(104, 'Seema', 'Joshi', 'SEEMA',
'9876543213',
TO_DATE('20-04-2022','DD-MM-YYYY'),
'SALESMAN',
1800,
300,
101,
10);

COMMIT;


/* =================================================
   INSERT INTO SALGRADE
   ================================================= */

INSERT INTO SALGRADE VALUES (1, 1000, 2000);
INSERT INTO SALGRADE VALUES (2, 2001, 3000);
INSERT INTO SALGRADE VALUES (3, 3001, 4000);
INSERT INTO SALGRADE VALUES (4, 4001, 5000);

COMMIT;


/* =================================================
   1. DISPLAY STRUCTURE OF SALGRADE
   ================================================= */

DESC SALGRADE;


/* =================================================
   DISPLAY NAME, DNAME, SALARY, GRADE
   ================================================= */

SELECT
E.FIRST_NAME,
D.DEPARTMENT_NAME,
E.SALARY,
S.GRADE
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
JOIN SALGRADE S
ON E.SALARY BETWEEN S.LOSAL AND S.HISAL;


/* =================================================
   2. DISPLAY ENAME, SAL, MGR, DNAME
   SALARY > 2000
   ================================================= */

SELECT
E.FIRST_NAME,
E.SALARY,
E.MANAGER_ID,
D.DEPARTMENT_NAME
FROM Employees E
JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE E.SALARY > 2000;


/* =================================================
   3. LEFT OUTER JOIN
   DISPLAY EMPNO, ENAME, JOB, DEPTNO,
   DNAME, LOC
   ================================================= */

SELECT
E.EMPLOYEE_ID,
E.FIRST_NAME,
E.JOB_ID,
E.DEPARTMENT_ID,
D.DEPARTMENT_NAME,
D.LOCATION_ID
FROM Employees E
LEFT OUTER JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;


/* =================================================
   4. RIGHT OUTER JOIN
   DISPLAY ENAME, DNAME
   ================================================= */

SELECT
E.FIRST_NAME,
D.DEPARTMENT_NAME
FROM Employees E
RIGHT OUTER JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;


/* =================================================
   5. FULL OUTER JOIN
   DISPLAY EMPNO, DNAME, LOC
   ================================================= */

SELECT
E.EMPLOYEE_ID,
D.DEPARTMENT_NAME,
D.LOCATION_ID
FROM Employees E
FULL OUTER JOIN Departments D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;