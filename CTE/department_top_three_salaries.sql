-- Problem: Department Top Three Salaries (LeetCode - Hard)
-- Link: https://leetcode.com/problems/department-top-three-salaries/
-- Approach: CTE with DENSE_RANK() partitioned by departmentId and filtered by <= 3
-- Write your MySQL query statement below

WITH ranked AS (
    SELECT
        d.name AS Department,
        e.name AS Employee,
        DENSE_RANK() OVER (PARTITION BY departmentId ORDER BY salary DESC) AS rn,
        e.Salary
    FROM Employee AS e
    LEFT JOIN Department AS d
        ON d.id = e.departmentId
)
SELECT
    Department,
    Employee,
    Salary
FROM ranked
WHERE rn <= 3;
