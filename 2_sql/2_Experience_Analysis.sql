--EXPERIENCE

SELECT
[YearsAtCompany],
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition =1 THEN 1 ELSE 0 END) AS attrition_count
FROM employees
GROUP BY [YearsAtCompany]
ORDER BY [YearsAtCompany];