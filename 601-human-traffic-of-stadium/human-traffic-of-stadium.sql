# Write your MySQL query statement below
WITH qualifying_rows AS (
    SELECT
        id,
        visit_date,
        people,
        id - ROW_NUMBER() OVER (ORDER BY id) AS grp
    FROM Stadium
    WHERE people >= 100
),
streaks AS (
    SELECT
        id,
        visit_date,
        people,
        COUNT(*) OVER (PARTITION BY grp) AS streak_len
    FROM qualifying_rows
)
SELECT
    id,
    visit_date,
    people
FROM streaks
WHERE streak_len >= 3
ORDER BY visit_date ASC;