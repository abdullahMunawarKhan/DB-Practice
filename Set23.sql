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
INSERT INTO Departments VALUES (50, 'ADMIN', 105, 1005);

COMMIT;


/* =================================================
   INSERT INTO EMPLOYEES
   ================================================= */

INSERT INTO Employees
VALUES
(101, 'ALLEN', 'Smith', 'ALLEN',
'9876543210',
TO_DATE('01-01-2022','DD-MM-YYYY'),
'SALESMAN',
3000,
500,
201,
10);

INSERT INTO Employees
VALUES
(102, 'MARTIN', 'Jones', 'MARTIN',
'9876543211',
TO_DATE('10-02-2022','DD-MM-YYYY'),
'CLERK',
2500,
NULL,
201,
20);

INSERT INTO Employees
VALUES
(103, 'KING', 'Brown', 'KING',
'9876543212',
TO_DATE('15-03-2022','DD-MM-YYYY'),
'MANAGER',
5000,
NULL,
NULL,
30);

INSERT INTO Employees
VALUES
(104, 'BLAKE', 'Wilson', 'BLAKE',
'9876543213',
TO_DATE('20-04-2022','DD-MM-YYYY'),
'ANALYST',
4000,
NULL,
201,
40);

INSERT INTO Employees
VALUES
(105, 'JONES', 'Taylor', 'JONES',
'9876543214',
TO_DATE('25-05-2022','DD-MM-YYYY'),
'CLERK',
3500,
NULL,
201,
50);

COMMIT;


/* =================================================
   1. EMPLOYEES WHOSE SALARY IS
      GREATER THAN ALLEN
   ================================================= */

SELECT FIRST_NAME, SALARY
FROM Employees
WHERE SALARY >
(
    SELECT SALARY
    FROM Employees
    WHERE FIRST_NAME = 'ALLEN'
);


/* =================================================
   2. EMPLOYEES HAVING SAME JOB
      AS MARTIN
   ================================================= */

SELECT FIRST_NAME, JOB_ID
FROM Employees
WHERE JOB_ID =
(
    SELECT JOB_ID
    FROM Employees
    WHERE FIRST_NAME = 'MARTIN'
);


/* =================================================
   3. EMPLOYEES NOT WORKING IN
      DEPARTMENT OF KING
   ================================================= */

SELECT FIRST_NAME, DEPARTMENT_ID
FROM Employees
WHERE DEPARTMENT_ID <>
(
    SELECT DEPARTMENT_ID
    FROM Employees
    WHERE FIRST_NAME = 'KING'
);


/* =================================================
   4. EMPLOYEES EARNING MORE
      THAN BLAKE
   ================================================= */

SELECT FIRST_NAME, SALARY
FROM Employees
WHERE SALARY >
(
    SELECT SALARY
    FROM Employees
    WHERE FIRST_NAME = 'BLAKE'
);


/* =================================================
   5. EMPLOYEES HIRED AFTER JONES
   ================================================= */

SELECT FIRST_NAME, HIRE_DATE
FROM Employees
WHERE HIRE_DATE >
(
    SELECT HIRE_DATE
    FROM Employees
    WHERE FIRST_NAME = 'JONES'
);


/* =================================================
   6. EMPLOYEES HAVING SAME
      DEPARTMENT AS CLARK
   ================================================= */

/* Since CLARK record is not present,
   using ALLEN as example */

SELECT FIRST_NAME, DEPARTMENT_ID
FROM Employees
WHERE DEPARTMENT_ID =
(
    SELECT DEPARTMENT_ID
    FROM Employees
    WHERE FIRST_NAME = 'ALLEN'
);