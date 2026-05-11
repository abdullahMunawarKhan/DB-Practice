/* =================================================
   SET 22
   STORED PROCEDURE FOR GRADE
   ================================================= */

/* CREATE TABLES */

CREATE TABLE Stud_Marks (
    name VARCHAR2(30),
    total_marks NUMBER
);

CREATE TABLE Result (
    Roll NUMBER,
    Name VARCHAR2(30),
    Class VARCHAR2(30)
);


/* SAMPLE RECORD */

INSERT INTO Stud_Marks
VALUES ('Amit', 950);

COMMIT;


/* =================================================
   CREATE PROCEDURE
   ================================================= */

CREATE OR REPLACE PROCEDURE proc_Grade
(
    P_Roll NUMBER,
    P_Name VARCHAR2,
    P_Marks NUMBER
)

IS

    V_CLASS VARCHAR2(30);

BEGIN

    IF P_Marks <= 1500 AND P_Marks >= 990 THEN

        V_CLASS := 'DISTINCTION';

    ELSIF P_Marks BETWEEN 900 AND 989 THEN

        V_CLASS := 'FIRST CLASS';

    ELSIF P_Marks BETWEEN 825 AND 899 THEN

        V_CLASS := 'HIGHER SECOND CLASS';

    ELSE

        V_CLASS := 'FAIL';

    END IF;

    INSERT INTO Result
    VALUES
    (P_Roll, P_Name, V_CLASS);

    COMMIT;

END;
/