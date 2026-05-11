/* =================================================
   SET 16
   CHECK ODD / EVEN
   WITH USER DEFINED EXCEPTION
   ================================================= */

DECLARE
    NUM NUMBER := &NUM;

    NEGATIVE_NUMBER EXCEPTION;

BEGIN

    IF NUM < 0 THEN
        RAISE NEGATIVE_NUMBER;
    END IF;

    IF MOD(NUM, 2) = 0 THEN
        DBMS_OUTPUT.PUT_LINE('NUMBER IS EVEN');
    ELSE
        DBMS_OUTPUT.PUT_LINE('NUMBER IS ODD');
    END IF;

EXCEPTION

    WHEN NEGATIVE_NUMBER THEN
        DBMS_OUTPUT.PUT_LINE('NUMBER IS NEGATIVE');

END;
/