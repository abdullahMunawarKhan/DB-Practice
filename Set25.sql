/* =================================================
   SET 25
   TRIGGER ON LIBRARY TABLE
   ================================================= */

/* CREATE LIBRARY TABLE */

CREATE TABLE Library (
    Book_ID NUMBER,
    Book_Name VARCHAR2(50),
    Author VARCHAR2(50),
    Price NUMBER(10,2)
);


/* CREATE LIBRARY_AUDIT TABLE */

CREATE TABLE Library_Audit (
    Book_ID NUMBER,
    Book_Name VARCHAR2(50),
    Author VARCHAR2(50),
    Price NUMBER(10,2),
    Action_Type VARCHAR2(20),
    Action_Date DATE
);


/* SAMPLE RECORDS */

INSERT INTO Library VALUES (1, 'DBMS', 'Korth', 500);
INSERT INTO Library VALUES (2, 'Java', 'James', 600);

COMMIT;


/* =================================================
   CREATE TRIGGER
   ================================================= */

CREATE OR REPLACE TRIGGER trg_library_audit

BEFORE UPDATE OR DELETE
ON Library

FOR EACH ROW

BEGIN

    INSERT INTO Library_Audit
    VALUES
    (
        :OLD.Book_ID,
        :OLD.Book_Name,
        :OLD.Author,
        :OLD.Price,

        CASE
            WHEN UPDATING THEN 'UPDATED'
            WHEN DELETING THEN 'DELETED'
        END,

        SYSDATE
    );

END;
/