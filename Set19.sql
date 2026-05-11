/* =================================================
   SET 19
   LIBRARY FINE CALCULATION
   ================================================= */

/* CREATE TABLES */

CREATE TABLE Borrower (
    Rollin NUMBER,
    Name VARCHAR2(30),
    DateofIssue DATE,
    NameofBook VARCHAR2(50),
    Status VARCHAR2(5)
);

CREATE TABLE Fine (
    Roll_no NUMBER,
    Date_Return DATE,
    Amount NUMBER(10,2)
);


/* SAMPLE RECORD */

INSERT INTO Borrower
VALUES
(1, 'Amit',
TO_DATE('01-01-2024','DD-MM-YYYY'),
'DBMS',
'I');

COMMIT;


/* PL/SQL BLOCK */

DECLARE

    V_ROLLNO NUMBER := &ROLLNO;
    V_BOOK VARCHAR2(50) := '&BOOKNAME';

    V_ISSUE_DATE DATE;
    V_DAYS NUMBER;
    V_FINE NUMBER := 0;

BEGIN

    SELECT DateofIssue
    INTO V_ISSUE_DATE
    FROM Borrower
    WHERE Rollin = V_ROLLNO
    AND NameofBook = V_BOOK;

    V_DAYS := TRUNC(SYSDATE - V_ISSUE_DATE);

    IF V_DAYS BETWEEN 15 AND 30 THEN

        V_FINE := V_DAYS * 5;

    ELSIF V_DAYS > 30 THEN

        V_FINE := (30 * 5) + ((V_DAYS - 30) * 50);

    END IF;

    UPDATE Borrower
    SET Status = 'R'
    WHERE Rollin = V_ROLLNO;

    IF V_FINE > 0 THEN

        INSERT INTO Fine
        VALUES
        (V_ROLLNO, SYSDATE, V_FINE);

    END IF;

    DBMS_OUTPUT.PUT_LINE('BOOK SUBMITTED');
    DBMS_OUTPUT.PUT_LINE('FINE AMOUNT = ' || V_FINE);

    COMMIT;

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('RECORD NOT FOUND');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR OCCURRED');

END;
/