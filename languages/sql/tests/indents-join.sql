WITH a AS (
    SELECT 1
),
b AS (
    SELECT 2
)
SELECT
    f(
        1,
        2
    ),
    c
FROM a
LEFT JOIN b
           ^ 0 eof
    ON a.id = b.id
                  ^ 0 eof
    AND a.c = 1
WHERE c = 1
           ^ 0 eof
    AND d = 2
GROUP BY
    c
ORDER BY c;
ALTER TABLE a
             ^ 0 eof
    ADD CONSTRAINT b PRIMARY KEY (c);
INSERT INTO a (b)
VALUES
    (1),
    (2);
UPDATE a
SET
    b = 1
WHERE c = 2;
