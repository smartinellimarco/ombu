CREATE FUNCTION f(
    a int,
    b int
) RETURNS int AS $$
DECLARE
    n int := 0;
    m int;
BEGIN
    IF a > 1 THEN
        n := 1;
    ELSIF b THEN
        n := 2;
    ELSE
        n := 3;
    END IF;
    FOR r IN SELECT 1 LOOP
        n := 4;
    END LOOP;
    WHILE n < 5 LOOP
        n := 5;
    END LOOP;
    RETURN CASE
        WHEN a THEN 1
        ELSE 2
    END;
EXCEPTION
    WHEN others THEN
        RAISE;
END;
$$ LANGUAGE plpgsql;
