-- a
^ @comment.around +1
^^^^ @comment.inside
-- b
^^^^ @comment.inside
CREATE TABLE a (
^ @class.around +3
^ @definition.struct +3
^ @fold +3
^ @function.around +3
             ^ @name
               ^ @class.inside +3
    b int,
    ^^^^^ @entry.around
    ^^^^^ @entry.inside
    c int
    ^^^^^ @entry.around
    ^^^^^ @entry.inside
);

SELECT f(1, 2)
^ @fold +1
^ @function.around +1
         ^ @parameter.around
         ^ @parameter.inside
            ^ @parameter.around
            ^ @parameter.inside
FROM a;

CREATE VIEW v AS SELECT 1;
^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.struct
^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
            ^ @name
