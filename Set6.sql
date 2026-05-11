/* =========================
   CREATE EMPLOYEES TABLE
   ========================= */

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
    DEPARTMENT_ID NUMBER(4)
);


/* =========================
   CREATE DEPARTMENTS TABLE
   ========================= */

CREATE TABLE Departments (
    DEPARTMENT_ID NUMBER(4) PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR2(30) NOT NULL,
    MANAGER_ID NUMBER(6),
    LOCATION_ID NUMBER(4)
);


/* =========================
   INSERT SAMPLE RECORDS
   ========================= */

INSERT INTO Departments VALUES (10, 'IT', 101, 1001);
INSERT INTO Departments VALUES (20, 'HR', 102, 1002);
INSERT INTO Departments VALUES (30, 'Finance', 103, 1003);

INSERT INTO Employees
VALUES
(101, 'Amit', 'Sharma', 'AMIT', '9876543210',
TO_DATE('01-01-2023','DD-MM-YYYY'),
'IT_PROG', 50000, NULL, NULL, 10);

INSERT INTO Employees
VALUES
(102, 'Neha', 'Patil', 'NEHA', '9876543211',
TO_DATE('15-02-2023','DD-MM-YYYY'),
'HR_REP', 40000, NULL, 101, 20);

INSERT INTO Employees
VALUES
(103, 'Rohit', 'Verma', 'ROHIT', '9876543212',
TO_DATE('20-03-2023','DD-MM-YYYY'),
'FIN_ACC', 45000, NULL, 101, 30);

COMMIT;


/* =================================================
   1. CREATE EmpTest BY COPYING STRUCTURE + DATA
   ================================================= */

CREATE TABLE EmpTest AS
SELECT * FROM Employees;


/* =================================================
   2. ADD NEW ROW INTO EmpTest
   Ename SHOULD HAVE CURRENT USER
   ================================================= */

INSERT INTO EmpTest
(EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL,
PHONE_NUMBER, HIRE_DATE, JOB_ID, SALARY,
COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID)

VALUES
(104, USER, 'Kumar', 'USER1',
'9999999999',
SYSDATE,
'IT_PROG',
55000,
NULL,
101,
10);

COMMIT;


/* =================================================
   3. UPDATE EmpTest
   INCREASE SALARY BY 15%
   ================================================= */

UPDATE EmpTest
SET SALARY = SALARY + (SALARY * 0.15);


/* =================================================
   4. INCREASE SALARY BY 10%
   FOR EMPLOYEES WORKING IN PUNE
   ================================================= */

/* Assuming department 10 is Pune */

UPDATE EmpTest
SET SALARY = SALARY + (SALARY * 0.10)
WHERE DEPARTMENT_ID = 10;


/* =================================================
   5. DELETE ALL COMMON DATA
   FROM EmpTest
   ================================================= */

DELETE FROM EmpTest
WHERE EMPLOYEE_ID IN
(
    SELECT EMPLOYEE_ID
    FROM Employees
);


/* =================================================
   6. DELETE EMPLOYEES
   IN DEPTNO 10
   DO NOT COMMIT
   ================================================= */

DELETE FROM EmpTest
WHERE DEPARTMENT_ID = 10;


/* =================================================
   7. ROLLBACK CHANGES
   ================================================= */

ROLLBACK;


/* =================================================
   DISPLAY FINAL DATA
   ================================================= */

SELECT * FROM EmpTest;