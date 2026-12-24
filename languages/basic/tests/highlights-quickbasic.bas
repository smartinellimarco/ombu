DECLARE FUNCTION f% (a AS INTEGER, b$())
^^^^^^^ @keyword.function
        ^^^^^^^^ @keyword.function
                 ^^ @function
                     ^ @variable.parameter
                       ^^ @keyword.storage.type
                          ^^^^^^^ @type.builtin
                                   ^^ @variable.parameter
DEFINT A-Z
^^^^^^ @function.builtin
       ^ @variable
        ^ @operator
         ^ @variable
TYPE pt
^^^^ @keyword.storage.type
     ^^ @type
  x AS INTEGER
  ^ @variable.other.member
    ^^ @keyword.storage.type
       ^^^^^^^ @type.builtin
  n AS STRING * 10
  ^ @variable.other.member
    ^^ @keyword.storage.type
       ^^^^^^ @type.builtin
              ^ @operator
                ^^ @constant.numeric.integer
END TYPE
^^^^^^^^ @keyword.storage.type
COMMON SHARED /blk/ p() AS pt, q
^^^^^^ @keyword.storage.type
       ^^^^^^ @keyword.storage.modifier
               ^^^ @variable
                    ^ @variable
                        ^^ @keyword.storage.type
                           ^^ @type
                               ^ @variable
DIM SHARED r(1 TO 5) AS pt
^^^ @keyword.storage.type
    ^^^^^^ @keyword.storage.modifier
           ^ @variable
             ^ @constant.numeric.integer
               ^^ @keyword.operator
                  ^ @constant.numeric.integer
                     ^^ @keyword.storage.type
                        ^^ @type
CONST MAX = 5
^^^^^ @keyword.storage.type
      ^^^ @constant
          ^ @operator
            ^ @constant.numeric.integer
SELECT CASE a$
^^^^^^ @keyword.control.conditional
       ^^^^ @keyword.control.conditional
            ^^ @variable
CASE "x", IS > 5, 1 TO 3
^^^^ @keyword.control.conditional
     ^^^ @string
          ^^ @keyword.operator
             ^ @operator
               ^ @constant.numeric.integer
                  ^ @constant.numeric.integer
                    ^^ @keyword.operator
                       ^ @constant.numeric.integer
  CALL g(r(1).x)
  ^^^^ @keyword.control
       ^ @function
         ^ @variable
           ^ @constant.numeric.integer
              ^ @variable.other.member
  h 1, , 2
  ^ @function
    ^ @constant.numeric.integer
         ^ @constant.numeric.integer
CASE ELSE
^^^^ @keyword.control.conditional
     ^^^^ @keyword.control.conditional
  DO UNTIL a > 1
  ^^ @keyword.control.repeat
     ^^^^^ @keyword.control.repeat
           ^ @variable
             ^ @operator
               ^ @constant.numeric.integer
    a = a + 1
    ^ @variable
      ^ @operator
        ^ @variable
          ^ @operator
            ^ @constant.numeric.integer
  LOOP
  ^^^^ @keyword.control.repeat
END SELECT
^^^^^^^^^^ @keyword.control.conditional
IF a THEN
^^ @keyword.control.conditional
   ^ @variable
     ^^^^ @keyword.control.conditional
  PRINT "b"
  ^^^^^ @function.builtin
        ^^^ @string
ELSEIF NOT b THEN
^^^^^^ @keyword.control.conditional
       ^^^ @keyword.operator
           ^ @variable
             ^^^^ @keyword.control.conditional
  EXIT SUB
  ^^^^^ @keyword.control
       ^^^ @keyword.function
END IF
^^^^^^ @keyword.control.conditional
loop1:
^^^^^ @label
FOR i = 1 TO 3: NEXT i
^^^ @keyword.control.repeat
    ^ @variable
      ^ @operator
        ^ @constant.numeric.integer
          ^^ @keyword.control.repeat
             ^ @constant.numeric.integer
                ^^^^ @keyword.control.repeat
                     ^ @variable
CLS : GOTO loop1
^^^ @function.builtin
      ^^^^ @keyword.control
           ^^^^^ @label
FUNCTION f% (a AS INTEGER, b$()) STATIC
^^^^^^^^ @keyword.function
         ^^ @function
             ^ @variable.parameter
               ^^ @keyword.storage.type
                  ^^^^^^^ @type.builtin
                           ^^ @variable.parameter
                                 ^^^^^^ @keyword.storage.modifier
  f% = UBOUND(b$) * a
  ^^ @variable
     ^ @operator
       ^^^^^^ @function.builtin
              ^^ @variable.parameter
                  ^ @operator
                    ^ @variable.parameter
END FUNCTION
^^^^^^^^^^^^ @keyword.function
REM $INCLUDE: 'a.bi'
^^^^^^^^^^^^^^^^^^^^ @comment.line
