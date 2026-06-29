CREATE DATABASE IF NOT EXISTS employee_attrition;
USE employee_attrition;

SET SQL_SAFE_UPDATES = 0;

-- Total Employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Total Attrition
SELECT COUNT(*) AS total_attrition
FROM employees
WHERE Attrition = 'Yes';

-- Overall Attrition Rate
SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2) AS attrition_rate
FROM employees;

-- Department-wise Attrition
SELECT Department,
COUNT(*) AS total_attrition
FROM employees
WHERE Attrition='Yes'
GROUP BY Department;

-- Salary-wise Attrition
WITH SalaryCTE AS
(
SELECT *,
CASE
WHEN MonthlyIncome < 3000 THEN 'Low'
WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium'
ELSE 'High'
END AS Salary_Group
FROM employees
)

SELECT Salary_Group,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2) AS attrition_rate
FROM SalaryCTE
GROUP BY Salary_Group
ORDER BY attrition_rate DESC;

-- Salary + Overtime Analysis
WITH SalaryCTE AS
(
SELECT *,
CASE
WHEN MonthlyIncome < 3000 THEN 'Low'
WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium'
ELSE 'High'
END AS Salary_Group
FROM employees
)

SELECT
Salary_Group,
OverTime,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2) AS attrition_rate
FROM SalaryCTE
GROUP BY Salary_Group, OverTime
ORDER BY attrition_rate DESC;

-- Job Role Attrition
SELECT
JobRole,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2) AS attrition_rate
FROM employees
GROUP BY JobRole
ORDER BY attrition_rate DESC;

-- Experience-wise Attrition
WITH ExperienceCTE AS
(
SELECT *,
CASE
WHEN TotalWorkingYears < 3 THEN '0-3 Yrs'
WHEN TotalWorkingYears BETWEEN 3 AND 7 THEN '3-7 Yrs'
WHEN TotalWorkingYears BETWEEN 8 AND 15 THEN '8-15 Yrs'
ELSE '15+ Yrs'
END AS Exp_Group
FROM employees
)

SELECT
Exp_Group,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2) AS attrition_rate
FROM ExperienceCTE
GROUP BY Exp_Group
ORDER BY attrition_rate DESC;

-- Salary + Experience Analysis
WITH EmployeeGroups AS
(
SELECT *,
CASE
WHEN MonthlyIncome < 3000 THEN 'Low'
WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Medium'
ELSE 'High'
END AS Salary_Group,

CASE
WHEN TotalWorkingYears < 3 THEN '0-3 Yrs'
WHEN TotalWorkingYears BETWEEN 3 AND 7 THEN '3-7 Yrs'
WHEN TotalWorkingYears BETWEEN 8 AND 15 THEN '8-15 Yrs'
ELSE '15+ Yrs'
END AS Exp_Group

FROM employees
)

SELECT
Salary_Group,
Exp_Group,
COUNT(*) AS total_employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*),
2) AS attrition_rate
FROM EmployeeGroups
GROUP BY Salary_Group, Exp_Group
ORDER BY attrition_rate DESC;