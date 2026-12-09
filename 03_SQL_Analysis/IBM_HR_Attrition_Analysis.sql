USE ibm_hr_analysis;
Describe employees;
SHOW COLUMNS FROM employees;
SHOW CREATE TABLE employees;
SELECT
    COLUMN_NAME,
    COLUMN_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'ibm_hr_analysis'
AND TABLE_NAME = 'employees'
ORDER BY ORDINAL_POSITION;
ALTER TABLE employees
RENAME COLUMN Business_travel TO BusinessTravel;
SHOW COLUMNS FROM employees;
ALTER TABLE employees
RENAME COLUMN Daily_rate TO DailyRate;
SHOW COLUMNS FROM employees;

SELECT COUNT(*) AS total_employees
FROM employees;

SELECT *
FROM employees
LIMIT 5;

-- How many employees have left the company, and how many are still working? --
SELECT
    Attrition,
    COUNT(*) AS Employee_Count
FROM employees
GROUP BY Attrition;

-- Which department has more employees leaving?-- 
   SELECT 
   Department,
    Attrition,
    COUNT(*) AS Employee_Count
FROM employees
GROUP BY Department, Attrition
ORDER BY Department, Attrition;

-- Sales has the highest attrition rate: 20.63%. --
-- Research & Development has the highest number of employees leaving: 133. 
-- Human Resources has an attrition rate of 19.05%.

-- Which department has the highest employee attrition rate? --
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM employees
GROUP BY Department
ORDER BY Attrition_Rate DESC;

-- Does overtime affect employee attrition?--
SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM employees
GROUP BY OverTime
ORDER BY Attrition_Rate DESC;

-- Age group vs employee attrition --
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and Above'
    END AS Age_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS Employees_Left,

    ROUND(
        SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate

FROM employees

GROUP BY Age_Group

ORDER BY Attrition_Rate DESC;

-- Job satisfaction vs attrition --   
SELECT
    JobSatisfaction,
    COUNT(*) AS Total_Employees,

    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS Employees_Left,

    ROUND(
        SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate

FROM employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- Salary vs attrition --
SELECT
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Below 3000'
        WHEN MonthlyIncome BETWEEN 3000 AND 5000 THEN '3000-5000'
        WHEN MonthlyIncome BETWEEN 5001 AND 8000 THEN '5001-8000'
        ELSE 'Above 8000'
    END AS Salary_Group,

    COUNT(*) AS Total_Employees,

    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS Employees_Left,

    ROUND(
        SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate

FROM employees
GROUP BY Salary_Group
ORDER BY Attrition_Rate DESC;

-- Does employee attrition differ between male and female employees? --

SELECT 
   Gender,
   COUNT(*) AS Total_Employees,
   
SUM(CASE
     WHEN Attrition = 'Yes' THEN 1
     ELSE 0
 END) AS Employees_left,
 
Round(
	SUM(CASE 
        WHEN Attrition = 'Yes' THEN 1
     ELSE 0
	END) * 100.0/ COUNT(*), 2
    )AS Attrition_Rate

FROM Employees
GROUP BY GENDER
ORDER BY Attrition_Rate DESC;

-- Which job roles experience the highest employee attrition? --
SELECT 
      JobRole,
	  COUNT(*) AS Total_Employees,
      
SUM(CASE
    WHEN Attrition= 'Yes' THEN 1
    ELSE 0
    END) AS Employees_left,
    
ROUND( 
	SUM(CASE
      WHEN Attrition = 'Yes' THEN 1
      ELSE 0
      END) * 100.0/ COUNT(*), 2
     ) AS Attrition_Rate

FROM Employees
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;

-- Are employees who travel frequently for business more likely to leave? --
SELECT
 BusinessTravel,
 COUNT(*) AS Total_Employees,
 
 SUM(CASE
     WHEN Attrition='Yes' THEN 1
     ELSE 0
     END) AS Employees_left,
     
ROUND(
   SUM(CASE
   WHEN Attrition = 'Yes' THEN 1
   ELSE 0
   END) * 100.0/ COUNT(*), 2
   ) AS Attrition_Rate
   
   FROM Employees
   GROUP BY BusinessTravel
   ORDER BY Attrition_Rate DESC;
   
   -- Are employees who have worked at the company for fewer years more likely to leavE
   SELECT
   CASE
   WHEN YearsatCompany BETWEEN 0 AND 2 THEN '0-2 Years'
   WHEN YearsatCompany BETWEEN 3 AND 5 THEN '3-5 Years'
   WHEN YearsatCompany BETWEEN 6 AND 10 THEN '6-10 Years'
   WHEN YearsatCompany BETWEEN 11 AND 20 THEN '11-20 Years'
ELSE 'Above 20 Years'
END AS Group_experience,
COUNT(*) AS Total_Employees,
 SUM(CASE
     WHEN Attrition= 'Yes' then 1
     else 0
     end) as Employees_Left,
     
	ROUND(
    SUM(CASE
        WHEN Attrition= 'Yes' then 1
     else 0
     end) * 100.0/ COUNT(*), 2
     )AS Attrition_Rate
     
     FROM Employees
     GROUP BY Group_experience
     ORDER BY Attrition_Rate DESC;
     
     -- Are employees who have not received a promotion for a long time more likely to leave?
SELECT
CASE
    WHEN YearsSinceLastPromotion BETWEEN 0 AND 1 THEN '0-1 Years'
   WHEN YearsSinceLastPromotion BETWEEN 2 AND 3 THEN '2-3 Years'
   WHEN YearsSinceLastPromotion BETWEEN 4 AND 5 THEN '4–5 years'
   WHEN YearsSinceLastPromotion BETWEEN 6 AND 10 THEN '6–10 years'
  ELSE 'Above 10 Years'
  END AS Promotion_Group,
     COUNT(*) AS Total_Employees,
  SUM(case
      WHEN Attrition = 'Yes' THEN 1
      ELSE 0
      END) AS Employees_Left,
   
  ROUND(
  SUM(CASE 
      WHEN Attrition = 'Yes' THEN 1 
      ELSE 0
      END) * 100.0/ COUNT(*), 2
      ) AS Attrition_Rate
      
      FROM Employees
      GROUP BY Promotion_Group
      ORDER BY Attrition_Rate DESC;
      
      -- Are employees who have stayed in the same job role for a long time more likely to leave?
      SELECT 
      CASE 
      WHEN YearsinCurrentRole BETWEEN 0 AND 1 THEN '0-1 Years'
      WHEN YearsinCurrentRole BETWEEN 2 AND 3 THEN '2-3 Years'
      WHEN YearsinCurrentRole BETWEEN 4 AND 5 THEN '4–5 years'
      WHEN YearsinCurrentRole BETWEEN 6 AND 10 THEN '6–10 years'
      ELSE 'Above 10 Years'
      END AS Current_Role_Group,
      COUNT(*) AS Total_Employees,
      SUM(CASE
		  WHEN Attrition = 'Yes' THEN 1
          ELSE 0
          END) AS Employees_Left,
          
	ROUND(
    SUM(CASE 
        WHEN Attrition= 'Yes' THEN 1
        ELSE 0
        END) *100.0/ COUNT(*), 2
        )AS Attrition_Rate
        
  FROM Employees
  GROUP BY Current_Role_Group
  ORDER BY Attrition_Rate DESC;
        
      
      

    
    
    
    
    
    
    
    
    
    
    
    
    





