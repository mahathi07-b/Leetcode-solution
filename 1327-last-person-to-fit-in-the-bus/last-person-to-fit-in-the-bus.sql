# Write your MySQL query statement below
WITH BoardingOrder AS (
    SELECT
        person_name,
        turn,
        SUM(weight) OVER (ORDER BY turn ASC) AS total_weight
    FROM Queue
)
SELECT person_name
FROM BoardingOrder
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;