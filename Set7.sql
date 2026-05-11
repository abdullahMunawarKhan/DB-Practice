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
NULL,
10);

INSERT INTO Employees
VALUES
(102, 'Neha', 'Patil', 'NEHA',
'9876543211',
TO_DATE('15-02-2023','DD-MM-YYYY'),
'HR_REP',
40000,
NULL,
101,
20);

INSERT INTO Employees
VALUES
(103, 'Rohit', 'Verma', 'ROHIT',
'9876543212',
TO_DATE('20-03-2023','DD-MM-YYYY'),
'FIN_ACC',
45000,
NULL,
101,
30);

COMMIT;


/* =================================================
   1. START TRANSACTION,
      INSERT NEW EMPLOYEE,
      COMMIT TRANSACTION
   ================================================= */

INSERT INTO Employees
VALUES
(104, 'Karan', 'Joshi', 'KARAN',
'9999999999',
SYSDATE,
'IT_PROG',
55000,
NULL,
101,
10);

COMMIT;


/* =================================================
   2. START TRANSACTION,
      UPDATE SALARY,
      ROLLBACK TRANSACTION
   ================================================= */

UPDATE Employees
SET SALARY = SALARY + 5000
WHERE EMPLOYEE_ID = 101;

ROLLBACK;


/* =================================================
   3. CREATE SAVEPOINT SP1,
      UPDATE SALARY,
      ROLLBACK TO SP1
   ================================================= */

SAVEPOINT SP1;

UPDATE Employees
SET SALARY = SALARY + 10000
WHERE EMPLOYEE_ID = 102;

ROLLBACK TO SP1;


/* =================================================
   4. DEMONSTRATE MULTIPLE SAVEPOINTS
   ================================================= */

SAVEPOINT SP_A;

UPDATE Employees
SET SALARY = SALARY + 2000
WHERE EMPLOYEE_ID = 101;

SAVEPOINT SP_B;

UPDATE Employees
SET SALARY = SALARY + 3000
WHERE EMPLOYEE_ID = 103;

ROLLBACK TO SP_B;


/* =================================================
   5. DELETE EMPLOYEE RECORD
      AND COMMIT CHANGES
   ================================================= */

DELETE FROM Employees
WHERE EMPLOYEE_ID = 103;

COMMIT;


/* =================================================
   DISPLAY FINAL DATA
   ================================================= */

SELECT * FROM Employees;