# Write your MySQL query statement below
WITH DailyTotals AS (
    SELECT
        visited_on,
        SUM(amount) AS day_amount
    FROM Customer
    GROUP BY visited_on
),
MovingMetrics AS (
    SELECT
        visited_on,
        SUM(day_amount) OVER (
            ORDER BY visited_on ASC
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS amount,
        ROUND(
            AVG(day_amount) OVER (
                ORDER BY visited_on ASC
                ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
            ),
            2
        ) AS average_amount,
        DATEDIFF(visited_on, MIN(visited_on) OVER ()) AS days_since_start
    FROM DailyTotals
)
SELECT
    visited_on,
    amount,
    average_amount
FROM MovingMetrics
WHERE days_since_start >= 6
ORDER BY visited_on ASC;