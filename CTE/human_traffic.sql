-- Problem: Human Traffic of Stadium (LeetCode - Hard)
-- Link: https://leetcode.com/problems/human-traffic-of-stadium/
-- Approach: Multi-step CTEs using the Gaps and Islands pattern 
-- Write your MySQL query statement below

WITH FILTERED AS 
    (SELECT
    id, 
    visit_date,
    people
    from Stadium 
     WHERE people >= 100) ,
grouped as
    (SELECT id,
    id - ROW_NUMBER() over(order by id) as group_id,
    visit_date,
    people
    from
   FILTERED
    ),
    
counting as(select id,
visit_date,
people , count(*) over(partition by group_id) as cnt from grouped )

SELECT 
id,
visit_date,
people
FROM counting
where cnt >= 3 
order by visit_date asc 

