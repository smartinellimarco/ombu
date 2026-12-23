-- the ones of Transact-SQL
^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
SET NOCOUNT ON
^^^ @keyword
    ^^^^^^^ @variable
            ^^ @keyword
GO
^^ @keyword
CREATE PROCEDURE dbo.[Do it] @a int = 1, @b nvarchar(10) OUTPUT AS
^^^^^^ @keyword
       ^^^^^^^^^ @keyword
                 ^^^ @namespace
                     ^^^^^^^ @function
                             ^^ @variable.parameter
                                ^^^ @type.builtin
                                    ^ @operator
                                      ^ @constant.numeric.integer
                                         ^^ @variable.parameter
                                            ^^^^^^^^ @type.builtin
                                                     ^^ @constant.numeric.integer
                                                         ^^^^^^ @keyword
                                                                ^^ @keyword
BEGIN
^^^^^ @keyword
    DECLARE @c decimal(10, 2), @d int
    ^^^^^^^ @keyword
            ^^ @variable
               ^^^^^^^ @type.builtin
                       ^^ @constant.numeric.integer
                           ^ @constant.numeric.integer
                               ^^ @variable
                                  ^^^ @type.builtin
    SELECT TOP 10 @c = [Some Name] FROM #t WITH (NOLOCK)
    ^^^^^^ @keyword
           ^^^ @keyword
               ^^ @constant.numeric.integer
                  ^^ @variable
                     ^ @operator
                       ^^^^^^^^^^^ @variable
                                   ^^^^ @keyword
                                        ^^ @type
                                           ^^^^ @keyword
                                                 ^^^^^^ @keyword
    IF @@ROWCOUNT = 0
    ^^ @keyword.control.conditional
       ^^^^^^^^^^ @variable.builtin
                  ^ @operator
                    ^ @constant.numeric.integer
    BEGIN
    ^^^^^ @keyword
        PRINT N'none'
        ^^^^^ @keyword
              ^^^^^^^ @string
        RETURN
        ^^^^^^ @keyword.control.return
    END
    ^^^ @keyword
    ELSE
    ^^^^ @keyword.control.conditional
        EXEC dbo.other @a, @b = 'x'
        ^^^^ @keyword
             ^^^ @namespace
                 ^^^^^ @function
                       ^^ @variable
                           ^^ @variable
                              ^ @operator
                                ^^^ @string
    WHILE @a < 10
    ^^^^^ @keyword.control.repeat
          ^^ @variable
             ^ @operator
               ^^ @constant.numeric.integer
        SET @a += 1
        ^^^ @keyword
            ^^ @variable
               ^^ @operator
                  ^ @constant.numeric.integer
    BEGIN TRY
    ^^^^^^^^^ @keyword.control.exception
        INSERT dbo.t (a) VALUES (1)
        ^^^^^^ @keyword
               ^^^ @namespace
                   ^ @type
                      ^ @variable.other.member
                         ^^^^^^ @keyword
                                 ^ @constant.numeric.integer
    END TRY
    ^^^^^^^ @keyword.control.exception
    BEGIN CATCH
    ^^^^^^^^^^^ @keyword.control.exception
        THROW
        ^^^^^ @keyword.control.exception
    END CATCH
    ^^^^^^^^^ @keyword.control.exception
END
^^^ @keyword
GO
^^ @keyword
