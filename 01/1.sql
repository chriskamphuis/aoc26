WITH values AS (
    SELECT * AS x
    FROM 'input.csv'
), selection AS (
    SELECT x, COUNT(x) as c
    FROM values
    GROUP BY x
    ORDER BY c DESC
    LIMIT 3
)
SELECT PRODUCT(x) as solution
FROM selection