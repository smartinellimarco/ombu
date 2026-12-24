CREATE TABLE IDENTIFIER(:a) (b INT);
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
                        ^^ @parameter.around
                        ^^ @parameter.inside
                            ^^^^^^^ @class.inside
                             ^^^^^ @entry.around
                             ^^^^^ @entry.inside
INSERT INTO c (d, e) SETTINGS f = 1, g = 0 FORMAT CSV;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
               ^ @parameter.inside
               ^^ @parameter.around
                  ^ @parameter.around
                  ^ @parameter.inside
