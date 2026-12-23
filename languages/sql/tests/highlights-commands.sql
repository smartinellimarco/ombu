-- the ones the grammar has no rule for
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
ANALYZE app.users;
^^^^^^^ @keyword
        ^^^ @type
            ^^^^^ @variable.other.member
SHOW TABLES FROM a;
^^^^ @keyword
     ^^^^^^ @keyword
            ^^^^ @keyword
                 ^ @type
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
^^^ @keyword
    ^^^^^^^ @keyword
            ^^^^^^^^^^^ @keyword
                        ^^^^^^^^^ @keyword
                                  ^^^^^ @keyword
                                        ^^^^ @keyword
                                             ^^^^^^^^^ @keyword
TRUNCATE TABLE a;
^^^^^^^^ @keyword
         ^^^^^ @keyword
               ^ @variable
LOAD DATA INPATH 'x' INTO TABLE a;
^^^^ @keyword
     ^^^^ @keyword
          ^^^^^^ @keyword
                 ^^^ @string
                     ^^^^ @keyword
                          ^^^^^ @variable
                                ^ @variable
ALTER USER a IDENTIFIED BY 'b';
^^^^^ @keyword
      ^^^^ @keyword
           ^ @variable
             ^^^^^^^^^^ @keyword
                        ^^ @keyword
                           ^^^ @string
SELECT DATE_TRUNC(a, MONTH), DATEDIFF(DAY, b, c);
^^^^^^ @keyword
       ^^^^^^^^^^ @function.builtin
                  ^ @variable
                     ^^^^^ @constant.builtin
                             ^^^^^^^^ @function.builtin
                                      ^^^ @constant.builtin
                                           ^ @variable
                                              ^ @variable
MERGE INTO a USING b ON a.id = b.id WHEN MATCHED THEN DELETE;
^^^^^ @keyword
      ^^^^ @keyword
           ^ @type
             ^^^^^ @keyword
                   ^ @type
                     ^^ @keyword
                        ^ @type
                          ^^ @variable.other.member
                             ^ @operator
                               ^ @type
                                 ^^ @variable.other.member
                                    ^^^^ @keyword.control.conditional
                                         ^^^^^^^ @keyword
                                                 ^^^^ @keyword.control.conditional
                                                      ^^^^^^ @keyword
VACUUM;
^^^^^^ @function
