WITH a AS (
    -- below
    SELECT 1
),
b AS ( -- after
    SELECT 2
)
SELECT
    -- below
    f( -- after
        1,
        2
    ),
    c
FROM a
LEFT JOIN b
    -- below
    ON a.id = b.id
                  ^ 0 eof
    AND a.c = 1
WHERE c = 1 -- after
                    ^ 0 eof
    AND d = 2
GROUP BY
    -- below
    c
ORDER BY c;
ALTER TABLE a -- after
                      ^ 0 eof
    ADD CONSTRAINT b PRIMARY KEY (c);
INSERT INTO a (b)
VALUES
    -- below
    (1),
    (2);
UPDATE a
SET -- after
    b = 1
WHERE c = 2;
