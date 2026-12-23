/* the ones of PostgreSQL */
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.block
CREATE OR REPLACE FUNCTION app.f(a int, OUT b text) RETURNS SETOF int LANGUAGE plpgsql AS $$
^^^^^^ @keyword
       ^^ @keyword.operator
          ^^^^^^^ @keyword
                  ^^^^^^^^ @keyword
                           ^^^ @namespace
                               ^ @function
                                 ^ @variable.parameter
                                   ^^^ @type.builtin
                                        ^^^ @keyword
                                            ^ @variable.parameter
                                              ^^^^ @type.builtin
                                                    ^^^^^^^ @keyword
                                                            ^^^^^ @keyword
                                                                  ^^^ @type.builtin
                                                                      ^^^^^^^^ @keyword
                                                                               ^^^^^^^ @string.special.symbol
                                                                                       ^^ @keyword
DECLARE
^^^^^^^ @keyword
    n int := 0;
    ^ @variable
      ^^^ @type.builtin
          ^^ @operator
             ^ @constant.numeric.integer
BEGIN
^^^^^ @keyword
    FOR r IN SELECT * FROM t LOOP
    ^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.operator
             ^^^^^^ @keyword
                    ^ @operator
                      ^^^^ @keyword
                           ^ @type
                             ^^^^ @keyword.control.repeat
        IF r.a > 1 THEN
        ^^ @keyword.control.conditional
           ^ @type
             ^ @variable.other.member
               ^ @operator
                 ^ @constant.numeric.integer
                   ^^^^ @keyword.control.conditional
            RAISE NOTICE 'a %', r.a;
            ^^^^^ @keyword.control.exception
                  ^^^^^^ @keyword
                         ^^^^^ @string
                                ^ @type
                                  ^ @variable.other.member
        ELSIF r.b THEN
        ^^^^^ @keyword.control.conditional
              ^ @type
                ^ @variable.other.member
                  ^^^^ @keyword.control.conditional
            RETURN QUERY SELECT 1;
            ^^^^^^^^^^^^ @keyword.control.return
                         ^^^^^^ @keyword
                                ^ @constant.numeric.integer
        END IF;
        ^^^^^^ @keyword.control.conditional
    END LOOP;
    ^^^^^^^^ @keyword.control.repeat
    RETURN n;
    ^^^^^^ @keyword.control.return
           ^ @variable
EXCEPTION
^^^^^^^^^ @keyword.control.exception
    WHEN others THEN
    ^^^^ @keyword.control.exception
         ^^^^^^ @type
                ^^^^ @keyword.control.exception
        PERFORM app.g(n);
        ^^^^^^^ @keyword
                ^^^ @namespace
                    ^ @function
                      ^ @variable
END;
^^^ @keyword
$$;
SELECT "a"."B", a::app.kind, b::numeric(10, 2), c->>'d', e[1], $1, :name, ARRAY[1, 2] FROM "T";
^^^^^^ @keyword
       ^^^ @type
           ^^^ @variable.other.member
                ^ @variable
                 ^^ @operator
                   ^^^ @namespace
                       ^^^^ @type
                             ^ @variable
                              ^^ @operator
                                ^^^^^^^ @type.builtin
                                        ^^ @constant.numeric.integer
                                            ^ @constant.numeric.integer
                                                ^ @variable
                                                 ^^^ @operator
                                                    ^^^ @string
                                                         ^ @variable
                                                           ^ @constant.numeric.integer
                                                               ^^ @variable.parameter
                                                                   ^^^^^ @variable.parameter
                                                                          ^^^^^ @keyword
                                                                                ^ @constant.numeric.integer
                                                                                   ^ @constant.numeric.integer
                                                                                      ^^^^ @keyword
                                                                                           ^^^ @type
CREATE TYPE app.kind AS ENUM ('a', 'b');
^^^^^^ @keyword
       ^^^^ @keyword
            ^^^ @namespace
                ^^^^ @type
                     ^^ @keyword
                        ^^^^ @type.builtin
                              ^^^ @string
                                   ^^^ @string
INSERT INTO a VALUES (1) ON CONFLICT (id) DO UPDATE SET b = excluded.b RETURNING id;
^^^^^^ @keyword
       ^^^^ @keyword
            ^ @type
              ^^^^^^ @keyword
                      ^ @constant.numeric.integer
                         ^^^^^^^^^^^ @keyword
                                      ^^ @variable
                                          ^^ @keyword
                                             ^^^^^^ @keyword
                                                    ^^^ @keyword
                                                        ^ @variable.other.member
                                                          ^ @operator
                                                            ^^^^^^^^ @type
                                                                     ^ @variable.other.member
                                                                       ^^^^^^^^^ @keyword
                                                                                 ^^ @variable
\set x 1
^^^^^^^^ @keyword.directive
COPY t (a, b) FROM stdin;
^^^^ @keyword
     ^ @type
        ^ @variable
           ^ @variable
              ^^^^ @keyword
                   ^^^^^ @keyword
1	2
^^^ @string
\.
^^ @keyword.directive
