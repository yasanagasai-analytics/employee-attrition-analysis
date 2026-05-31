--SALARY
SELECT TOP 5 MonthlyIncome FROM employees;

SELECT
t.salary_band,
COUNT(*) AS total_employees,
SUM(CASE WHEN t.Attrition= 1 THEN 1 ELSE 0 END) AS attrition_count 
FROM (
SELECT
Attrition,
MonthlyIncome,
CASE
WHEN MonthlyIncome <3000 THEN 'Low Salary'
WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium Salary'
ELSE  'High Salary'
END AS salary_band
FROM employees
)t
GROUP BY t.salary_band
ORDER BY attrition_count DESC;
