' c
^^^ @comment.line
Dim x As Integer
^^^ @keyword.storage.type
    ^ @variable
      ^^ @keyword.storage.type
         ^^^^^^^ @type.builtin
SUB Foo(b AS LONG, c AS STRING)
^^^ @keyword.function
    ^^^ @function
       ^ @punctuation.bracket
        ^ @variable.parameter
                 ^ @punctuation.delimiter
                        ^^^^^^ @type.builtin
    PRINT "x"; b
    ^^^^^ @function.builtin
          ^^^ @string
             ^ @punctuation.delimiter
               ^ @variable.parameter
END SUB
^^^^^^^ @keyword.function
FUNCTION Bar(d AS SINGLE) AS DOUBLE
^^^^^^^^ @keyword.function
         ^^^ @function
    IF d > 1 AND NOT d < 3 THEN
    ^^ @keyword.control.conditional
         ^ @operator
             ^^^ @keyword.operator
                 ^^^ @keyword.operator
                           ^^^^ @keyword.control.conditional
        RETURN 1.5
        ^^^^^^ @keyword.control.return
               ^^^ @constant.numeric
    ELSE
    ^^^^ @keyword.control.conditional
        a = 2 MOD 3
              ^^^ @keyword.operator
    END IF
    ^^^^^^ @keyword.control.conditional
    FOR i = 1 TO 10
    ^^^ @keyword.control.repeat
              ^^ @keyword.control.repeat
        SLEEP
        ^^^^^ @function.builtin
    NEXT i
    ^^^^ @keyword.control.repeat
    DO
    ^^ @keyword.control.repeat
        Foo(1)
        ^^^ @function
    LOOP UNTIL a = 1
    ^^^^ @keyword.control.repeat
         ^^^^^ @keyword.control.repeat
END FUNCTION
x = Len("a")
    ^^^ @function.builtin
