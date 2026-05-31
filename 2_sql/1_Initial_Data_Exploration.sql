SELECT  * FROM INFORMATION_SCHEMA.TABLES;
EXEC sp_rename '[raw_data.cscv]', 'employees';
SELECT * FROM employees;
SELECT COUNT(*) FROM employees;
SELECT TOP 5 * FROM employees;

SELECT COUNT(*) AS total_employees
FROM employees;

SELECT Attrition, COUNT(*) AS Count
FROM employees
GROUP BY Attrition;

SELECT COUNT(CASE WHEN Attrition = 1 THEN 1 END) * 100.0/COUNT(*) AS attrition_rate
FROM employees;

SELECT *
FROM employees
WHERE Age IS NULL
OR Department IS NULL
OR MonthlyIncome IS NULL;

SELECT Department, COUNT(*) AS total
FROM employees
GROUP BY Department
ORDER BY total DESC;

SELECT 
Department,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition = 1 THEN 1 ELSE 0 END) AS attrition_count
FROM employees
GROUP BY Department
ORDER BY attrition_count DESC;
