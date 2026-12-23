10 REM hello
^^ @label
   ^^^^^^^^^ @comment.line
20 LET A = 1
   ^^^ @keyword.storage.type
       ^ @variable
         ^ @operator
           ^ @constant.numeric
30 PRINT "X"; A, B
   ^^^^^ @function.builtin
         ^^^ @string
            ^ @punctuation.delimiter
               ^ @punctuation.delimiter
40 IF A > 1 AND B < 2 THEN GOTO 60
   ^^ @keyword.control.conditional
            ^^^ @keyword.operator
                      ^^^^ @keyword.control.conditional
                           ^^^^ @keyword.control
                                ^^ @label
50 FOR I = 1 TO 10 STEP 2
   ^^^ @keyword.control.repeat
             ^^ @keyword.control.repeat
                   ^^^^ @keyword.control.repeat
70 NEXT I
   ^^^^ @keyword.control.repeat
90 GOSUB 200
   ^^^^^ @keyword.control
100 DIM Z(10)
    ^^^ @keyword.storage.type
        ^ @variable
         ^ @punctuation.bracket
            ^ @punctuation.bracket
110 END
    ^^^ @keyword.control
200 RETURN
    ^^^^^^ @keyword.control.return
