/* =================================================
   SET 20
   CREATE TABLES
   ================================================= */

CREATE TABLE student (
    S_ID NUMBER PRIMARY KEY,
    name VARCHAR2(30),
    dept_name VARCHAR2(30),
    tot_cred NUMBER
);

CREATE TABLE instructor (
    T_ID NUMBER PRIMARY KEY,
    name VARCHAR2(30),
    dept_name VARCHAR2(30),
    salary NUMBER(10,2)
);

CREATE TABLE course (
    course_id NUMBER PRIMARY KEY,
    title VARCHAR2(50),
    dept_name VARCHAR2(30),
    credits NUMBER
);


/* =================================================
   INSERT SAMPLE RECORDS
   ================================================= */

INSERT INTO student VALUES (1, 'Amit', 'Computer', 25);
INSERT INTO student VALUES (2, 'Amol', 'Computer', 30);
INSERT INTO student VALUES (3, 'Neha', 'IT', 20);
INSERT INTO student VALUES (4, 'Ramesh', 'Computer', 28);

INSERT INTO instructor VALUES (101, 'Ajay', 'Computer', 50000);
INSERT INTO instructor VALUES (102, 'Amit', 'IT', 40000);
INSERT INTO instructor VALUES (103, 'Amol', 'Computer', 45000);
INSERT INTO instructor VALUES (104, 'Neha', 'Mechanical', 35000);

INSERT INTO course VALUES (1, 'DBMS', 'Computer', 5);
INSERT INTO course VALUES (2, 'OS', 'Computer', 4);
INSERT INTO course VALUES (3, 'Java', 'IT', 4);

COMMIT;


/* =================================================
   i. AVERAGE SALARY > 42000
   ================================================= */

SELECT
dept_name,
AVG(salary) AS avg_salary
FROM instructor
GROUP BY dept_name
HAVING AVG(salary) > 42000;


/* =================================================
   ii. INCREASE SALARY OF COMPUTER
   DEPARTMENT BY 10%
   ================================================= */

UPDATE instructor
SET salary = salary + (salary * 0.10)
WHERE dept_name = 'Computer';

COMMIT;


/* =================================================
   iii. INSTRUCTORS NOT NAMED
   AMOL OR AMIT
   ================================================= */

SELECT *
FROM instructor
WHERE name NOT IN ('Amol', 'Amit');


/* =================================================
   iv. STUDENT NAMES CONTAINING 'am'
   ================================================= */

SELECT *
FROM student
WHERE LOWER(name) LIKE '%am%';


/* =================================================
   v. STUDENTS FROM COMPUTER
   DEPARTMENT TAKING DBMS
   ================================================= */

SELECT S.name
FROM student S
JOIN course C
ON S.dept_name = C.dept_name
WHERE S.dept_name = 'Computer'
AND C.title = 'DBMS';