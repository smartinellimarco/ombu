-- the ones of Oracle
^^^^^^^^^^^^^^^^^^^^^ @comment.line
CREATE OR REPLACE PACKAGE BODY app.p AS
^^^^^^ @keyword
       ^^ @keyword.operator
          ^^^^^^^ @keyword
                  ^^^^^^^ @keyword
                          ^^^^ @keyword
                               ^^^ @namespace
                                   ^ @function
                                     ^^ @keyword
    total NUMBER(10) := 0;
    ^^^^^ @variable
          ^^^^^^ @type.builtin
                 ^^ @constant.numeric.integer
                     ^^ @operator
                        ^ @constant.numeric.integer
    FUNCTION f(a IN NUMBER, b OUT VARCHAR2) RETURN NUMBER IS
    ^^^^^^^^ @keyword
             ^ @function
               ^ @variable.parameter
                 ^^ @keyword.operator
                    ^^^^^^ @type.builtin
                            ^ @variable.parameter
                              ^^^ @keyword
                                  ^^^^^^^^ @type.builtin
                                            ^^^^^^ @keyword
                                                   ^^^^^^ @type.builtin
                                                          ^^ @keyword.operator
        c employees.id%TYPE;
        ^ @variable
          ^^^^^^^^^ @type
                    ^^ @variable.other.member
                      ^ @operator
                       ^^^^ @keyword
    BEGIN
    ^^^^^ @keyword
        <<again>>
        ^^^^^^^^^ @label
        LOOP
        ^^^^ @keyword.control.repeat
            EXIT WHEN a > 1;
            ^^^^ @keyword.control.repeat
                 ^^^^ @keyword.control.conditional
                      ^ @variable
                        ^ @operator
                          ^ @constant.numeric.integer
        END LOOP;
        ^^^^^^^^ @keyword.control.repeat
        RETURN q'[it's]' || a;
        ^^^^^^ @keyword.control.return
               ^^^^^^^^^ @string
                         ^^ @operator
                            ^ @variable
    END f;
    ^^^ @keyword
        ^ @function
END p;
^^^ @keyword
    ^ @function
/
SELECT SYSDATE FROM dual;
^^^^^^ @keyword
       ^^^^^^^ @function.builtin
               ^^^^ @keyword
                    ^^^^ @type
