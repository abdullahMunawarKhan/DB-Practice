/* =================================================
   1. CREATE dept1 TABLE
   ================================================= */

CREATE TABLE dept1 (
    deptno NUMBER PRIMARY KEY,
    dname VARCHAR2(30) NOT NULL,
    loc VARCHAR2(30) NOT NULL
);


/* =================================================
   2. ADD COLUMN mgr
   ================================================= */

ALTER TABLE dept1
ADD mgr NUMBER;


/* =================================================
   3. CREATE empl TABLE
   ================================================= */

CREATE TABLE empl (
    empno NUMBER,
    ename VARCHAR2(20),
    sal NUMBER(10,2),
    deptno NUMBER
);


/* =================================================
   4. ADD CONSTRAINTS ON empl TABLE
   ================================================= */

/* PRIMARY KEY */

ALTER TABLE empl
ADD CONSTRAINT pk_emp
PRIMARY KEY (empno);


/* NOT NULL */

ALTER TABLE empl
MODIFY ename VARCHAR2(20) NOT NULL;


/* CHECK CONSTRAINT */

ALTER TABLE empl
ADD CONSTRAINT chk_sal
CHECK (sal > 10000);


/* FOREIGN KEY */

ALTER TABLE empl
ADD CONSTRAINT fk_dept
FOREIGN KEY (deptno)
REFERENCES dept1(deptno);


/* =================================================
   INSERT SAMPLE RECORDS
   ================================================= */

INSERT INTO dept1 VALUES (10, 'IT', 'Pune', 101);
INSERT INTO dept1 VALUES (20, 'HR', 'Mumbai', 102);

INSERT INTO empl VALUES (1, 'Amit', 25000, 10);
INSERT INTO empl VALUES (2, 'Neha', 30000, 20);

COMMIT;


/* =================================================
   5. CREATE TABLE dept11, emp11
   FROM dept1, empl
   ================================================= */

CREATE TABLE dept11 AS
SELECT * FROM dept1;

CREATE TABLE emp11 AS
SELECT * FROM empl;


/* =================================================
   6. ADD NEW COLUMN address
   ================================================= */

ALTER TABLE empl
ADD address VARCHAR2(30);


/* =================================================
   7. RENAME sal COLUMN TO salary
   ================================================= */

ALTER TABLE empl
RENAME COLUMN sal TO salary;


/* =================================================
   8. DISPLAY CONSTRAINT NAMES
   ================================================= */

SELECT constraint_name, constraint_type
FROM user_constraints
WHERE table_name = 'EMPL';