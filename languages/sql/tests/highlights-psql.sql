SELECT 1\; SELECT 2;
^^^^^^ @keyword
       ^ @constant.numeric.integer
           ^^^^^^ @keyword
                  ^ @constant.numeric.integer
COPY a FROM stdin\; SELECT 3;
^^^^ @keyword
     ^ @type
       ^^^^ @keyword
            ^^^^^ @keyword
                    ^^^^^^ @keyword
                           ^ @constant.numeric.integer
\set b 1
^^^^^^^^ @keyword.directive
WITH RECURSIVE a(b) AS (
^^^^ @keyword
     ^^^^^^^^^ @keyword
               ^ @type
                 ^ @variable.other.member
                    ^^ @keyword
  SELECT 1
  ^^^^^^ @keyword
         ^ @constant.numeric.integer
) SEARCH DEPTH FIRST BY b SET c
  ^^^^^^^^^^^^^^^^^^^^^ @keyword
                        ^ @variable
                          ^^^ @keyword
                              ^ @variable
CYCLE b SET d USING e
^^^^^ @keyword
      ^ @variable
        ^^^ @keyword
            ^ @variable
              ^^^^^ @keyword
                    ^ @type
SELECT * FROM a;
^^^^^^ @keyword
       ^ @operator
         ^^^^ @keyword
              ^ @type
EXPLAIN (ANALYZE ON, COSTS OFF) EXECUTE a(1);
^^^^^^^ @keyword
         ^^^^^^^ @variable
                 ^^ @keyword
                     ^^^^^ @variable
                           ^^^ @variable
                                ^^^^^^^ @keyword
                                        ^ @function
                                          ^ @constant.numeric.integer
INSERT INTO a VALUES (1) ON CONFLICT (b) DO SELECT FOR UPDATE RETURNING *;
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^^^^^ @keyword
                      ^ @constant.numeric.integer
                         ^^^^^^^^^^^ @keyword
                                      ^ @variable
                                         ^^ @keyword
                                            ^^^^^^ @keyword
                                                   ^^^ @keyword
                                                       ^^^^^^ @keyword
                                                              ^^^^^^^^^ @keyword
                                                                        ^ @operator
CREATE RULE a AS ON INSERT TO b DO INSTEAD (
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @variable
              ^^ @keyword
                 ^^ @keyword
                    ^^^^^^ @keyword
                           ^^ @keyword
                              ^ @variable
                                ^^^^^^^^^^ @keyword
  DELETE FROM c;
  ^^^^^^ @keyword
         ^^^^ @keyword
              ^ @type
  INSERT INTO d DEFAULT VALUES
  ^^^^^^ @keyword
         ^^^^ @keyword
              ^ @type
                ^^^^^^^^^^^^^^ @keyword
);
SELECT * FROM a WHERE b UNION TABLE c;
^^^^^^ @keyword
       ^ @operator
         ^^^^ @keyword
              ^ @type
                ^^^^^ @keyword
                      ^ @variable
                        ^^^^^ @keyword
                              ^^^^^ @keyword
                                    ^ @variable
CREATE VIEW a AS SELECT 1 FROM b WITH CHECK OPTION;
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^ @keyword
                 ^^^^^^ @keyword
                        ^ @constant.numeric.integer
                          ^^^^ @keyword
                               ^ @type
                                 ^^^^^^^^^^^^^^^^^ @keyword
