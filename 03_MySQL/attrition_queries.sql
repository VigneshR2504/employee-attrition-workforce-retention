-- Employee Attrition & Workforce Retention Intelligence System
-- Run in MySQL Workbench, one block at a time (select it, press Ctrl+Enter)

-- 1. Database and table (column order matches cleaned_data.csv)
CREATE DATABASE IF NOT EXISTS hr_attrition;
USE hr_attrition;

CREATE TABLE employees (
  Age INT, Attrition VARCHAR(3), BusinessTravel VARCHAR(30), DailyRate INT,
  Department VARCHAR(40), DistanceFromHome INT, Education INT, EducationField VARCHAR(30),
  EmployeeNumber INT PRIMARY KEY, EnvironmentSatisfaction INT, Gender VARCHAR(10),
  HourlyRate INT, JobInvolvement INT, JobLevel INT, JobRole VARCHAR(40),
  JobSatisfaction INT, MaritalStatus VARCHAR(15), MonthlyIncome INT, MonthlyRate INT,
  NumCompaniesWorked INT, OverTime VARCHAR(3), PercentSalaryHike INT,
  PerformanceRating INT, RelationshipSatisfaction INT, StockOptionLevel INT,
  TotalWorkingYears INT, TrainingTimesLastYear INT, WorkLifeBalance INT,
  YearsAtCompany INT, YearsInCurrentRole INT, YearsSinceLastPromotion INT,
  YearsWithCurrManager INT, AgeGroup VARCHAR(10), IncomeBand VARCHAR(12),
  TenureBand VARCHAR(10), AttritionFlag INT
);

-- 2. Import: right-click employees > Table Data Import Wizard > cleaned_data.csv

-- 3. Sanity checks
SELECT COUNT(*) FROM employees;                                  -- expect 1470
SELECT COUNT(*) - COUNT(DISTINCT EmployeeNumber) AS dup_ids FROM employees;  -- expect 0
SELECT Attrition, COUNT(*) FROM employees GROUP BY Attrition;    -- No 1233, Yes 237

-- Q1 Overall attrition rate (expect 1470 / 237 / 16.1)
SELECT COUNT(*) AS total_employees, SUM(AttritionFlag) AS employees_left,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees;

-- Q2 Attrition by department
SELECT Department, COUNT(*) AS headcount, SUM(AttritionFlag) AS left_count,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY Department ORDER BY attrition_pct DESC;

-- Q3 Job roles with highest attrition (at least 20 people)
SELECT JobRole, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY JobRole HAVING COUNT(*) >= 20 ORDER BY attrition_pct DESC;

-- Q4 Does overtime matter?
SELECT OverTime, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY OverTime;

-- Q5a Attrition by age group
SELECT AgeGroup, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY AgeGroup ORDER BY attrition_pct DESC;

-- Q5b Attrition by tenure band
SELECT TenureBand, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY TenureBand ORDER BY attrition_pct DESC;

-- Q6 Pay: leavers vs stayers
SELECT Attrition, COUNT(*) AS headcount, ROUND(AVG(MonthlyIncome)) AS avg_income,
       ROUND(AVG(YearsAtCompany), 1) AS avg_years_at_company
FROM employees GROUP BY Attrition;

-- Q7 Promotion gap
SELECT YearsSinceLastPromotion, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY YearsSinceLastPromotion ORDER BY YearsSinceLastPromotion;

-- Q8a Job satisfaction
SELECT JobSatisfaction, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY JobSatisfaction ORDER BY JobSatisfaction;

-- Q8b Work-life balance
SELECT WorkLifeBalance, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY WorkLifeBalance ORDER BY WorkLifeBalance;

-- Q9 Department x OverTime
SELECT Department, OverTime, COUNT(*) AS headcount,
       ROUND(100 * SUM(AttritionFlag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY Department, OverTime ORDER BY Department, OverTime;

-- Q10 Retention watchlist: current employees with most risk signals
SELECT EmployeeNumber, Department, JobRole, OverTime, MonthlyIncome,
       JobSatisfaction, YearsSinceLastPromotion,
       (OverTime = 'Yes') + (JobSatisfaction <= 2)
       + (YearsSinceLastPromotion >= 4) + (MonthlyIncome < 3000) AS risk_score
FROM employees
WHERE Attrition = 'No'
ORDER BY risk_score DESC, MonthlyIncome ASC
LIMIT 20;

-- 6. View for Power BI
CREATE VIEW vw_employee_risk AS
SELECT t.*,
       CASE WHEN t.RiskScore >= 3 THEN 'High'
            WHEN t.RiskScore = 2 THEN 'Medium'
            ELSE 'Low' END AS RiskLevel
FROM (
  SELECT e.*,
         (e.OverTime = 'Yes') + (e.JobSatisfaction <= 2)
         + (e.YearsSinceLastPromotion >= 4) + (e.MonthlyIncome < 3000) AS RiskScore
  FROM employees e
) t;

SELECT RiskLevel, COUNT(*) FROM vw_employee_risk GROUP BY RiskLevel;  -- expect High 87, Medium 393, Low 990
