CREATE OR REPLACE PACKAGE BODY p AS
    a NUMBER;
    b NUMBER;
    PROCEDURE q IS
        c NUMBER;
    BEGIN
        LOOP
            EXIT WHEN c > 1;
        END LOOP;
    END q;
END p;
/
