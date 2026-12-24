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
        ^ @variable.parameter
          ^^ @keyword.storage.type
             ^^^^ @type.builtin
                   ^ @variable.parameter
                     ^^ @keyword.storage.type
                        ^^^^^^ @type.builtin
    PRINT "x"; b
    ^^^^^ @function.builtin
          ^^^ @string
               ^ @variable.parameter
END SUB
^^^^^^^ @keyword.function
FUNCTION Bar(d AS SINGLE) AS DOUBLE
^^^^^^^^ @keyword.function
         ^^^ @function
             ^ @variable.parameter
               ^^ @keyword.storage.type
                  ^^^^^^ @type.builtin
                          ^^ @keyword.storage.type
                             ^^^^^^ @type.builtin
    IF d > 1 AND NOT d < 3 THEN
    ^^ @keyword.control.conditional
       ^ @variable.parameter
         ^ @operator
           ^ @constant.numeric.integer
             ^^^ @keyword.operator
                 ^^^ @keyword.operator
                     ^ @variable.parameter
                       ^ @operator
                         ^ @constant.numeric.integer
                           ^^^^ @keyword.control.conditional
        RETURN 1.5
        ^^^^^^ @keyword.control.return
               ^^^ @constant.numeric.float
    ELSE
    ^^^^ @keyword.control.conditional
        a = 2 MOD 3
        ^ @variable
          ^ @operator
            ^ @constant.numeric.integer
              ^^^ @keyword.operator
                  ^ @constant.numeric.integer
    END IF
    ^^^^^^ @keyword.control.conditional
    FOR i = 1 TO 10
    ^^^ @keyword.control.repeat
        ^ @variable
          ^ @operator
            ^ @constant.numeric.integer
              ^^ @keyword.control.repeat
                 ^^ @constant.numeric.integer
        SLEEP
        ^^^^^ @function.builtin
    NEXT i
    ^^^^ @keyword.control.repeat
         ^ @variable
    DO
    ^^ @keyword.control.repeat
        Foo(1)
        ^^^ @function
            ^ @constant.numeric.integer
    LOOP UNTIL a = 1
    ^^^^ @keyword.control.repeat
         ^^^^^ @keyword.control.repeat
               ^ @variable
                 ^ @operator
                   ^ @constant.numeric.integer
END FUNCTION
^^^^^^^^^^^^ @keyword.function
x = Len("a")
^ @variable
  ^ @operator
    ^^^ @function.builtin
        ^^^ @string
