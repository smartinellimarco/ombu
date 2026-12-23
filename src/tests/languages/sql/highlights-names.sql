-- note
^^^^^^^ @comment.line
CREATE TABLE IF NOT EXISTS app.users (
^^^^^^ @keyword
             ^^ @keyword
                ^^^ @keyword.operator
                           ^^^ @namespace
                              ^ @punctuation.delimiter
                               ^^^^^ @type
                                     ^ @punctuation.bracket
    id BIGINT PRIMARY KEY,
    ^^ @variable.other.member
       ^^^^^^ @type.builtin
              ^^^^^^^ @keyword
                         ^ @punctuation.delimiter
    name VARCHAR(20) DEFAULT 'a'
         ^^^^^^^ @type.builtin
                 ^^ @constant.numeric.integer
                     ^^^^^^^ @attribute
                             ^^^ @string
);
SELECT u.id AS x, count(*), CAST(a AS int), 1.5, app.g(NULL) FROM app.users u
^^^^^^ @keyword
       ^ @type
         ^^ @variable.other.member
            ^^ @keyword
               ^ @variable
                  ^^^^^ @function.builtin
                        ^ @operator
                            ^^^^ @function.builtin
                                 ^ @variable.other.member
                                      ^^^ @type.builtin
                                            ^^^ @constant.numeric.float
                                                     ^ @function
                                                       ^^^^ @constant.builtin
                                                                      ^^^^^ @type
                                                                            ^ @variable
LEFT JOIN b ON b.id = u.id AND u.name LIKE '%a' WHERE a IN (1, 2) ORDER BY 1 DESC LIMIT 1;
^^^^ @keyword
          ^ @type
                    ^ @operator
                           ^^^ @keyword.operator
                                      ^^^^ @keyword.operator
                                                        ^^ @keyword.operator
                                                                             ^^^^ @attribute
WITH t AS (SELECT true) INSERT INTO a (b, c) VALUES (1, 'x');
^^^^ @keyword
     ^ @type
                  ^^^^ @constant.builtin.boolean
                                       ^ @variable.other.member
CREATE FUNCTION f(a int) RETURNS int LANGUAGE plpgsql AS $$ BEGIN RETURN 1; END; $$;
                ^ @function
                  ^ @variable.parameter
                         ^^^^^^^ @keyword
                                              ^^^^^^^ @string.special.symbol
                                                         ^^ @punctuation.special
                                                            ^^^^^ @keyword
                                                                  ^^^^^^ @keyword.control.return
UPDATE a SET b = CASE WHEN c THEN 1 ELSE 2 END;
                 ^^^^ @keyword.control.conditional
                      ^^^^ @keyword.control.conditional
