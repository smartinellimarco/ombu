CREATE TRIGGER a ON b AFTER INSERT, UPDATE AS
^^^^^^ @keyword
       ^^^^^^^ @keyword
               ^ @function
                 ^^ @keyword
                    ^ @variable
                      ^^^^^ @keyword
                            ^^^^^^ @keyword
                                    ^^^^^^ @keyword
                                           ^^ @keyword
IF UPDATE(c) OR NOT UPDATE([d])
^^ @keyword.control.conditional
   ^^^^^^ @function
          ^ @variable
             ^^ @keyword.operator
                ^^^ @keyword.operator
                    ^^^^^^ @function
                           ^^^ @variable
  PRINT 'a'
  ^^^^^ @keyword
        ^^^ @string
GO
^^ @keyword
INSERT INTO a EXEC b 1
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^^^ @keyword
                   ^ @function
                     ^ @constant.numeric.integer
SELECT a FROM b OPTION (HASH JOIN, RECOMPILE)
^^^^^^ @keyword
       ^ @variable
         ^^^^ @keyword
              ^ @type
                ^^^^^^ @keyword
                        ^^^^^^^^^ @keyword
                                   ^^^^^^^^^ @variable
SELECT option FROM b WHERE c = option
^^^^^^ @keyword
       ^^^^^^ @variable
              ^^^^ @keyword
                   ^ @type
                     ^^^^^ @keyword
                           ^ @variable
                             ^ @operator
                               ^^^^^^ @variable
UPDATE STATISTICS a
^^^^^^^^^^^^^^^^^ @keyword
                  ^ @variable
SELECT a.[2002], [$(Name)], [<a, sysname, b>] FROM <a-b, sysname, c>
^^^^^^ @keyword
       ^ @type
         ^^^^^^ @variable.other.member
                 ^^^^^^^^^ @variable
                            ^^^^^^^^^^^^^^^^^ @variable
                                              ^^^^ @keyword
                                                   ^^^^^^^^^^^^^^^^^ @variable.parameter
SELECT COUNT([a]), b[1], [c d] FROM [e];
^^^^^^ @keyword
       ^^^^^ @function.builtin
             ^^^ @variable
                   ^ @variable
                     ^ @constant.numeric.integer
                         ^^^^^ @variable
                               ^^^^ @keyword
                                    ^^^ @type
