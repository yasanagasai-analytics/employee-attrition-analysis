--Attrition rate by Department(Percentage)

SELECT
Department,
COUNT(*) AS total,
SUM(CASE WHEN Attrition = 1 THEN 1 ELSE 0 END) AS attrition,
ROUND(
100.0 * SUM(CASE WHEN Attrition = 1 THEN 1 ELSE 0 END) / COUNT(*),
2
) AS attrition_rate
FROM employees
GROUP BY Department
ORDER BY attrition_rate DESC;

--Attrition by Job Role 

SELECT
[JobRole],
COUNT(*) AS total,
SUM(CASE WHEN Attrition = 1 THEN 1 ELSE 0 END) AS attrition
FROM employees
GROUP BY [JobRole]
ORDER BY attrition DESC;

--Work-Life Balance Impact

SELECT
[WorkLifeBalance],
COUNT(*) AS total,
SUM(CASE WHEN Attrition = 1 THEN 1 ELSE 0 END) AS attrition
FROM employees
GROUP BY [WorkLifeBalance]
ORDER BY attrition DESC;

SELECT * FROM employees;