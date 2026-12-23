-- name: overall
SELECT COUNT(*) AS employees,
       SUM(Attrition='Yes') AS leavers,
       ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_pct
FROM hr;

-- name: by_overtime
-- Does overtime matter?
SELECT OverTime AS overtime,
       COUNT(*) AS employees,
       SUM(Attrition='Yes') AS leavers,
       ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_pct
FROM hr
GROUP BY 1
ORDER BY attrition_pct DESC;

-- name: by_department
-- Which department loses most?
SELECT Department AS department,
       COUNT(*) AS employees,
       SUM(Attrition='Yes') AS leavers,
       ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_pct
FROM hr
GROUP BY 1
ORDER BY attrition_pct DESC;

-- name: by_job_role
-- Which roles are at risk?
SELECT JobRole AS job_role,
       COUNT(*) AS employees,
       SUM(Attrition='Yes') AS leavers,
       ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_pct
FROM hr
GROUP BY 1
ORDER BY attrition_pct DESC;

-- name: by_income_band
-- Does pay matter?
SELECT CASE WHEN CAST(MonthlyIncome AS INT)<3000 THEN '1: Under 3000' WHEN CAST(MonthlyIncome AS INT)<6000 THEN '2: 3000-5999' WHEN CAST(MonthlyIncome AS INT)<10000 THEN '3: 6000-9999' ELSE '4: 10000+' END AS income_band,
       COUNT(*) AS employees,
       SUM(Attrition='Yes') AS leavers,
       ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_pct
FROM hr
GROUP BY 1
ORDER BY attrition_pct DESC;

-- name: by_tenure
-- When do people leave?
SELECT CASE WHEN CAST(YearsAtCompany AS INT)<=2 THEN '1: 0-2 years' WHEN CAST(YearsAtCompany AS INT)<=5 THEN '2: 3-5 years' WHEN CAST(YearsAtCompany AS INT)<=10 THEN '3: 6-10 years' ELSE '4: 11+ years' END AS tenure,
       COUNT(*) AS employees,
       SUM(Attrition='Yes') AS leavers,
       ROUND(100.0*SUM(Attrition='Yes')/COUNT(*),1) AS attrition_pct
FROM hr
GROUP BY 1
ORDER BY attrition_pct DESC;
