/* =========================
   CREATE CUSTOMER TABLE
   ========================= */

CREATE TABLE Customer (
    C_Id NUMBER PRIMARY KEY,
    Cname VARCHAR2(50),
    City VARCHAR2(50)
);


/* =========================
   CREATE ACCOUNT TABLE
   ========================= */

CREATE TABLE Account (
    C_Id NUMBER,
    Acc_Type VARCHAR2(20),
    Amount NUMBER(10),

    FOREIGN KEY (C_Id)
    REFERENCES Customer(C_Id)
);


/* =========================
   INSERT INTO CUSTOMER
   ========================= */

INSERT INTO Customer VALUES (1, 'John', 'Nashik');
INSERT INTO Customer VALUES (2, 'Seema', 'Aurangabad');
INSERT INTO Customer VALUES (3, 'Amita', 'Nagar');
INSERT INTO Customer VALUES (4, 'Rakesh', 'Pune');
INSERT INTO Customer VALUES (5, 'Samata', 'Nashik');
INSERT INTO Customer VALUES (6, 'Ankita', 'Chandwad');
INSERT INTO Customer VALUES (7, 'Bhavika', 'Pune');
INSERT INTO Customer VALUES (8, 'Deepa', 'Mumbai');
INSERT INTO Customer VALUES (9, 'Nitin', 'Nagpur');
INSERT INTO Customer VALUES (10, 'Pooja', 'Pune');


/* =========================
   INSERT INTO ACCOUNT
   ========================= */

INSERT INTO Account VALUES (1, 'Current', 5000);
INSERT INTO Account VALUES (2, 'Saving', 20000);
INSERT INTO Account VALUES (3, 'Saving', 70000);
INSERT INTO Account VALUES (4, 'Saving', 50000);
INSERT INTO Account VALUES (6, 'Current', 35000);
INSERT INTO Account VALUES (7, 'Loan', 30000);
INSERT INTO Account VALUES (8, 'Saving', 50000);
INSERT INTO Account VALUES (9, 'Saving', 90000);
INSERT INTO Account VALUES (10, 'Loan', 8000);

COMMIT;


/* =========================
   DISPLAY TABLES
   ========================= */

SELECT * FROM Customer;

SELECT * FROM Account;


/* =========================
   DISPLAY SCHEMA
   ========================= */

DESC Customer;

DESC Account;

/* =====================================================
   1. cname, Acc_Type, amount of customers
      having Saving account
   ===================================================== */

SELECT C.Cname, A.Acc_Type, A.Amount
FROM Customer C
JOIN Account A
ON C.C_Id = A.C_Id
WHERE A.Acc_Type = 'Saving';


/* =====================================================
   2. NATURAL JOIN, LEFT JOIN, RIGHT JOIN
   ===================================================== */

/* NATURAL JOIN */

SELECT *
FROM Customer
NATURAL JOIN Account;


/* LEFT JOIN */

SELECT *
FROM Customer C
LEFT JOIN Account A
ON C.C_Id = A.C_Id;


/* RIGHT JOIN */

SELECT *
FROM Customer C
RIGHT JOIN Account A
ON C.C_Id = A.C_Id;


/* =====================================================
   3. Customers living in same city as 'Pooja'
   ===================================================== */

SELECT *
FROM Customer
WHERE City =
(
    SELECT City
    FROM Customer
    WHERE Cname = 'Pooja'
);


/* =====================================================
   4. Accounts having amount less than
      average bank amount
   ===================================================== */

SELECT *
FROM Account
WHERE Amount <
(
    SELECT AVG(Amount)
    FROM Account
);


/* =====================================================
   5. C_Id having maximum amount
   ===================================================== */

SELECT C_Id
FROM Account
WHERE Amount =
(
    SELECT MAX(Amount)
    FROM Account
);


/* =====================================================
   6. Amount and Acc_Type whose amount is
      minimum in that Acc_Type
   ===================================================== */

SELECT Amount, Acc_Type
FROM Account A1
WHERE Amount =
(
    SELECT MIN(A2.Amount)
    FROM Account A2
    WHERE A1.Acc_Type = A2.Acc_Type
);


/* =====================================================
   7. Accounts whose amount is higher than
      ANY Saving account amount
   ===================================================== */

SELECT Amount
FROM Account
WHERE Amount > ANY
(
    SELECT Amount
    FROM Account
    WHERE Acc_Type = 'Saving'
);