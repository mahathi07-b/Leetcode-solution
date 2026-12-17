# Write your MySQL query statement below
SELECT
    id,
    CASE
        WHEN p_id IS NULL THEN 'Root'
        WHEN EXISTS (
            SELECT 1
            FROM Tree child
            WHERE child.p_id = Tree.id
        ) THEN 'Inner'
        ELSE 'Leaf'
    END AS type
FROM Tree;