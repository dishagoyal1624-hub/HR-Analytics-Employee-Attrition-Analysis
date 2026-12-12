-- Q1. Overall Employee Attrition Count
SELECT 
    attrition,
	COUNT(*) AS total_employees
FROM hr_employees
GROUP BY attrition;

-- Q2. Department-wise Attrition Percentage
SELECT 
     department,
	 COUNT(*) AS total_employees,
	 SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
	 ROUND(
          SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) , 2
	 ) AS attrition_percentage
FROM hr_employees
GROUP BY department
ORDER BY attrition_percentage DESC;

-- Q3. Overtime vs Attrition
SELECT
    overtime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*), 2
    ) AS attrition_percentage
FROM hr_employees
GROUP BY overtime;

-- Q4. Monthly Income vs Attrition
SELECT
    attrition,
    COUNT(*) AS total_employees,
    ROUND(AVG(monthly_income), 2) AS average_monthly_income
FROM hr_employees
GROUP BY attrition;

-- Q5. Job Satisfaction vs Attrition
SELECT
     job_satisfaction,
	 COUNT(*) AS total_employees,
	 SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
	 ROUND(
         SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
	 ) AS attrition_percenatge
FROM hr_employees
GROUP BY job_satisfaction
ORDER BY job_satisfaction;

-- Q6. Years at Company vs Attrition
SELECT 
    CASE
	    WHEN years_at_company BETWEEN 0 AND 2 THEN '0-2 Years'
		WHEN years_at_company BETWEEN 3 AND 5 THEN '3-5 Years'
		WHEN years_at_company BETWEEN 6 AND 10 THEN '6-10 Years'
		ELSE 'Above 10 Years'
    END AS experience_group,
	COUNT(*) AS total_employees,
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
	ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
	) AS attrition_percentage
FROM hr_employees
GROUP BY experience_group
ORDER BY MIN(years_at_company);

-- Q7. Age Group vs Attrition
SELECT 
    CASE 
	   WHEN age BETWEEN 18 AND 25 THEN '18-25'
	   WHEN age BETWEEN 26 AND 35 THEN '26-35'
	   WHEN age BETWEEN 36 AND 45 THEN '36-45'
	   WHEN age BETWEEN 46 AND 55 THEN '46-55'
	   ELSE '56-60'
	END AS age_group,
	COUNT(*) AS total_employees,
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
	ROUND( 
       SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
	) AS attrition_percentage
FROM hr_employees
GROUP BY age_group
ORDER BY MIN(age);

-- Q8. Job Role vs Attrition
SELECT
     job_role,
	 COUNT(*) AS total_employees,
	 SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
	 ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
	 ) AS attrition_percentage
FROM hr_employees
GROUP BY job_role
ORDER BY attrition_percentage DESC;

-- Q9. Work-Life Balance vs Attrition
SELECT 
    work_life_balance,
	COUNT(*) AS total_employees,
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
	ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2
	) AS attrition_percentage
FROM hr_employees
GROUP BY work_life_balance
ORDER BY work_life_balance;

-- Q10. Education Field vs Attrition
SELECT
    education_field,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) AS attrition_percentage
FROM hr_employees
GROUP BY education_field
ORDER BY attrition_percentage DESC;
