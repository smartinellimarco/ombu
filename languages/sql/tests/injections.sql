-- TODO: a
^^^^^^^^^^ @comment
CREATE FUNCTION f() RETURNS int AS $$
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @sql
BEGIN
^^^^^ @sql
    RETURN 1;
    ^^^^^^^^^ @sql
END;
^^^^ @sql
$$ LANGUAGE plpgsql;
^^^^^^^^^^^^^^^^^^^^ @sql
CREATE FUNCTION g() RETURNS int LANGUAGE plpython3u AS $py$
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @sql
return 1
^^^^^^^^ @python
$py$;
^^^^^ @sql
DO $$ BEGIN PERFORM f(); END $$;
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @sql
SELECT {{ a | upper }} FROM b {% if c %} WHERE {% endif %} d;
^^^^^^^ @sql
       ^^^^^^^^^^^^^^^ @jinja
                       ^^^^^^^ @sql
                              ^^^^^^^^^^ @jinja
                                         ^^^^^^ @sql
                                               ^^^^^^^^^^^ @jinja
                                                           ^^ @sql
