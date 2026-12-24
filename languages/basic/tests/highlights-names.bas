10 REM hello
^^ @label
   ^^^^^^^^^ @comment.line
20 LET A = 1
^^ @label
   ^^^ @keyword.storage.type
       ^ @variable
         ^ @operator
           ^ @constant.numeric.integer
30 PRINT "X"; A, B
^^ @label
   ^^^^^ @function.builtin
         ^^^ @string
              ^ @variable
                 ^ @variable
40 IF A > 1 AND B < 2 THEN GOTO 60
^^ @label
   ^^ @keyword.control.conditional
      ^ @variable
        ^ @operator
          ^ @constant.numeric.integer
            ^^^ @keyword.operator
                ^ @variable
                  ^ @operator
                    ^ @constant.numeric.integer
                      ^^^^ @keyword.control.conditional
                           ^^^^ @keyword.control
                                ^^ @label
50 FOR I = 1 TO 10 STEP 2
^^ @label
   ^^^ @keyword.control.repeat
       ^ @variable
         ^ @operator
           ^ @constant.numeric.integer
             ^^ @keyword.control.repeat
                ^^ @constant.numeric.integer
                   ^^^^ @keyword.control.repeat
                        ^ @constant.numeric.integer
70 NEXT I
^^ @label
   ^^^^ @keyword.control.repeat
        ^ @variable
90 GOSUB 200
^^ @label
   ^^^^^ @keyword.control
         ^^^ @label
100 DIM Z(10)
^^^ @label
    ^^^ @keyword.storage.type
        ^ @variable
          ^^ @constant.numeric.integer
110 END
^^^ @label
    ^^^ @keyword.control
200 RETURN
^^^ @label
    ^^^^^^ @keyword.control.return
