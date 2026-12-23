# the ones of MySQL and BigQuery
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
CREATE TABLE `a b` (
^^^^^^ @keyword
       ^^^^^ @keyword
             ^^^^^ @type
    `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'x',
    ^^^^ @variable.other.member
         ^^^ @type.builtin
             ^^^^^^^^ @type.builtin
                      ^^^ @keyword.operator
                          ^^^^ @constant.builtin
                               ^^^^^^^^^^^^^^ @keyword
                                              ^^^^^^^ @keyword
                                                      ^^^ @string
    `kind` enum('a', 'b'),
    ^^^^^^ @variable.other.member
           ^^^^ @type.builtin
                ^^^ @string
                     ^^^ @string
    PRIMARY KEY (`id`),
    ^^^^^^^^^^^ @keyword
                 ^^^^ @variable
    KEY `k` (`kind`)
    ^^^ @keyword
        ^^^ @variable
             ^^^^^^ @variable
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
  ^^^^^^ @keyword
        ^ @operator
         ^^^^^^ @variable
                ^^^^^^^ @keyword
                        ^^^^^^^ @keyword
                               ^ @operator
                                ^^^^ @variable
SELECT `a`.`b`, "%x" FROM `t` WHERE c = "d" AND e IN ("f") AND g < NOW() - INTERVAL 1 DAY;
^^^^^^ @keyword
       ^^^ @type
           ^^^ @variable.other.member
                ^^^^ @string
                     ^^^^ @keyword
                          ^^^ @type
                              ^^^^^ @keyword
                                    ^ @variable
                                      ^ @operator
                                        ^^^ @string
                                            ^^^ @keyword.operator
                                                ^ @variable
                                                  ^^ @keyword.operator
                                                      ^^^ @string
                                                           ^^^ @keyword.operator
                                                               ^ @variable
                                                                 ^ @operator
                                                                   ^^^ @function.builtin
                                                                         ^ @operator
                                                                           ^^^^^^^^ @type.builtin
                                                                                    ^ @constant.numeric.integer
                                                                                      ^^^ @keyword
INSERT INTO t VALUES (1, "a");
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^^^^^ @keyword
                      ^ @constant.numeric.integer
                         ^^^ @string
SELECT * EXCEPT (a), STRUCT(1 AS b), SAFE_CAST(c AS INT64) FROM `project.dataset.table`, UNNEST(d) AS e;
^^^^^^ @keyword
       ^ @operator
         ^^^^^^ @keyword
                 ^ @variable
                     ^^^^^^ @function
                            ^ @constant.numeric.integer
                              ^^ @keyword
                                 ^ @variable
                                     ^^^^^^^^^ @function.builtin
                                               ^ @variable
                                                 ^^ @keyword
                                                    ^^^^^ @type.builtin
                                                           ^^^^ @keyword
                                                                ^^^^^^^^^^^^^^^^^^^^^^^ @type
                                                                                         ^^^^^^ @function.builtin
                                                                                                ^ @variable
                                                                                                   ^^ @keyword
                                                                                                      ^ @type
