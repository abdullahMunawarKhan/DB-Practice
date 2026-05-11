/* =================================================
   SET 35
   QUERIES
   ================================================= */

/* =================================================
   1. EMPLOYEES EARNING MORE THAN
   EACH EMPLOYEE OF SMALL BANK
   CORPORATION
   ================================================= */

SELECT employee_name
FROM Works
WHERE salary > ALL
(
    SELECT salary
    FROM Works
    WHERE company_name = 'Small Bank Corporation'
);


/* =================================================
   2. COMPANIES LOCATED IN EVERY CITY
   WHERE SMALL BANK CORPORATION EXISTS
   ================================================= */

SELECT company_name
FROM Company
WHERE city IN
(
    SELECT city
    FROM Company
    WHERE company_name = 'Small Bank Corporation'
);


/* =================================================
   3. EMPLOYEES EARNING MORE THAN
   AVERAGE SALARY OF THEIR COMPANY
   ================================================= */

SELECT W1.employee_name
FROM Works W1
WHERE W1.salary >
(
    SELECT AVG(W2.salary)
    FROM Works W2
    WHERE W1.company_name = W2.company_name
);


/* =================================================
   4. COMPANY HAVING
   MOST EMPLOYEES
   ================================================= */

SELECT company_name
FROM Works
GROUP BY company_name
HAVING COUNT(*) =
(
    SELECT MAX(COUNT(*))
    FROM Works
    GROUP BY company_name
);


/* =================================================
   5. COMPANY HAVING
   SMALLEST PAYROLL
   ================================================= */

SELECT company_name
FROM Works
GROUP BY company_name
HAVING SUM(salary) =
(
    SELECT MIN(SUM(salary))
    FROM Works
    GROUP BY company_name
);


/* =================================================
   6. COMPANIES WHOSE EMPLOYEES
   EARN MORE THAN AVERAGE SALARY
   OF FIRST BANK CORPORATION
   ================================================= */

SELECT DISTINCT company_name
FROM Works
GROUP BY company_name
HAVING AVG(salary) >
(
    SELECT AVG(salary)
    FROM Works
    WHERE company_name = 'First Bank Corporation'
);


/* =================================================
   7. UPDATE JONES CITY
   TO NEWTOWN
   ================================================= */

UPDATE Employee
SET city = 'Newtown'
WHERE employee_name = 'Jones';

COMMIT;