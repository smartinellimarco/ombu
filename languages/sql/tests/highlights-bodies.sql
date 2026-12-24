PREPARE a(int) AS SELECT 1;
^^^^^^^ @variable
        ^ @function
          ^^^ @variable
               ^^ @keyword
                  ^^^^^^ @keyword
                         ^ @constant.numeric.integer
ALTER PROC a AS
^^^^^ @keyword
      ^^^^ @keyword
           ^ @variable
             ^^ @keyword
SELECT 1
^^^^^^ @keyword
       ^ @constant.numeric.integer
GO
^^ @keyword
REPLACE TABLE a ENGINE = b AS SELECT 1;
^^^^^^^^^^^^^ @keyword
              ^ @type
                ^^^^^^ @keyword
                       ^ @operator
                         ^ @variable
                           ^^ @keyword
                              ^^^^^^ @keyword
                                     ^ @constant.numeric.integer
INSERT INTO a BY NAME SELECT 1;
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^^^^^^ @keyword
                      ^^^^^^ @keyword
                             ^ @constant.numeric.integer
CREATE TABLE a SELECT 1;
^^^^^^ @keyword
       ^^^^^ @keyword
             ^ @type
               ^^^^^^ @keyword
                      ^ @constant.numeric.integer
DECLARE GLOBAL TEMPORARY TABLE a (b int);
^^^^^^^^^^^^^^^^^^^^^^^^ @keyword
                         ^^^^^ @keyword
                               ^ @type
                                  ^ @variable.other.member
                                    ^^^ @type.builtin
