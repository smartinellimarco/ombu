FUNCTION A(b AS LONG) AS LONG
    IF b > 1 THEN
        RETURN 1
    ELSE
        c = 2
    END IF
    WHILE c < 3
        c = 1
    WEND
END FUNCTION
SELECT CASE a
CASE 1
    b
CASE ELSE
    c
END SELECT
TYPE d
    e AS LONG
    DECLARE SUB f()
PRIVATE:
    g AS LONG
END TYPE
h = i( _
    1, _
    2 _
)
NAMESPACE j
    ENUM k
        l
        m = 1
    END ENUM
END NAMESPACE
DO
    FOR n AS LONG = 1 TO 2
        ASM
            nop
        END ASM
    NEXT
LOOP
