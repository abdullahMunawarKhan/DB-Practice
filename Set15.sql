/* =================================================
   SET 15
   INSERT OR UPDATE EMP TABLE
   ================================================= */

/* CREATE EMP TABLE */

CREATE TABLE EMP (
    EMPNO NUMBER PRIMARY KEY,
    ENAME VARCHAR2(30),
    SAL NUMBER(10,2)
);


/* PL/SQL BLOCK */

DECLARE
    V_EMPNO EMP.EMPNO%TYPE := &EMPNO;
    V_ENAME EMP.ENAME%TYPE := '&ENAME';
    V_SAL EMP.SAL%TYPE := &SAL;
    V_COUNT NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO V_COUNT
    FROM EMP
    WHERE EMPNO = V_EMPNO;

    IF V_COUNT = 0 THEN

        INSERT INTO EMP
        VALUES (V_EMPNO, V_ENAME, V_SAL);

        DBMS_OUTPUT.PUT_LINE('RECORD INSERTED');

    ELSE

        UPDATE EMP
        SET ENAME = V_ENAME,
            SAL = V_SAL
        WHERE EMPNO = V_EMPNO;

        DBMS_OUTPUT.PUT_LINE('RECORD UPDATED');

    END IF;

    COMMIT;

END;
/