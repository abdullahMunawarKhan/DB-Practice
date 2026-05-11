/* =================================================
   SET 21
   TOP N SALARIES USING CURSOR
   ================================================= */

/* CREATE EMP TABLE */

CREATE TABLE EMP (
    EMPNO NUMBER PRIMARY KEY,
    ENAME VARCHAR2(30),
    SAL NUMBER(10,2)
);


/* SAMPLE RECORDS */

INSERT INTO EMP VALUES (101, 'Amit', 50000);
INSERT INTO EMP VALUES (102, 'Neha', 70000);
INSERT INTO EMP VALUES (103, 'Rohit', 45000);
INSERT INTO EMP VALUES (104, 'Seema', 80000);

COMMIT;


/* PL/SQL BLOCK */

DECLARE

    CURSOR C1 IS
    SELECT *
    FROM EMP
    ORDER BY SAL DESC;

    V_REC EMP%ROWTYPE;
    V_N NUMBER := &N;
    V_COUNT NUMBER := 0;

BEGIN

    OPEN C1;

    LOOP

        FETCH C1 INTO V_REC;

        EXIT WHEN C1%NOTFOUND OR V_COUNT = V_N;

        DBMS_OUTPUT.PUT_LINE
        (
            V_REC.EMPNO || ' ' ||
            V_REC.ENAME || ' ' ||
            V_REC.SAL
        );

        V_COUNT := V_COUNT + 1;

    END LOOP;

    CLOSE C1;

END;
/