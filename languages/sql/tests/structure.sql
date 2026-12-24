-- a
^ @comment.around +1
^ @fold +1
^^^^ @comment.inside
-- b
^^^^ @comment.inside
CREATE TABLE a (
^ @class.around +3
^ @definition.struct +3
             ^ @name
               ^ @class.inside +3
               ^ @fold +3
    b int,
    ^^^^^ @entry.inside
    ^^^^^^ @entry.around
    c int
    ^^^^^ @entry.around
    ^^^^^ @entry.inside
);

SELECT f(1, 2)
^ @fold +1
^ @function.around +1
       ^^^^^^^ @entry.around
       ^^^^^^^ @entry.inside
         ^ @parameter.inside
         ^^ @parameter.around
            ^ @parameter.around
            ^ @parameter.inside
FROM a;

CREATE VIEW v AS SELECT 1;
^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.struct
            ^ @name
                        ^ @entry.around
                        ^ @entry.inside

CREATE FUNCTION f(a int, b int) RETURNS int AS $$ SELECT 1; $$ LANGUAGE sql;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
                ^ @name
                  ^^^^^ @parameter.inside
                  ^^^^^^ @parameter.around
                         ^^^^^ @parameter.around
                         ^^^^^ @parameter.inside
                                                 ^^^^^^^^^^^ @function.inside
                                                  ^^^^^^^^ @function.around
                                                         ^ @entry.around
                                                         ^ @entry.inside

CREATE PACKAGE BODY p AS
^ @definition.module +6
^ @fold +6
                    ^ @name
    c NUMBER;
    ^ @fold +4
    PROCEDURE g IS
    ^ @definition.function +3
    ^ @fold +3
    ^ @function.around +3
              ^ @name
    BEGIN
    ^ @fold +2
    ^ @function.inside +2
        h;
    END;
END;
