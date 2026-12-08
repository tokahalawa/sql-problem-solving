-- Problem: New Companies (HackerRank - Advanced Select)
-- Link: https://www.hackerrank.com/challenges/the-company/problem
-- Approach: Left joins on company_code with COUNT(DISTINCT) to prevent duplicate fan-out.

SELECT
    c.company_code,
    c.founder,
    COUNT(DISTINCT l.lead_manager_code),
    COUNT(DISTINCT s.senior_manager_code),
    COUNT(DISTINCT m.manager_code),
    COUNT(DISTINCT e.employee_code)
FROM Company AS c
LEFT JOIN Lead_Manager AS l ON l.company_code = c.company_code
LEFT JOIN Senior_Manager AS s ON s.company_code = c.company_code
LEFT JOIN Manager AS m ON m.company_code = c.company_code
LEFT JOIN Employee AS e ON e.company_code = c.company_code
GROUP BY c.company_code, c.founder
ORDER BY c.company_code ASC;
