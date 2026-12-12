CREATE TABLE employee(
employee_id SERIAL PRIMARY KEY,
age INT,
department VARCHAR(50),
job_role VARCHAR(100),
monthly_income INT,
overtime TEXT,
job_satisfaction INT,
attrition TEXT
);
INSERT INTO employee(age,department,job_role,monthly_income,overtime,job_satisfaction,attrition)
VALUES (25,'Sales','Sales Executive',3500,'Yes',2,'Yes'),
       (32,'Research & Development','Research Scientist',5000,'No',4,'No'),
	   (28,'Human Resources','HR Specialist',4200,'Yes',3,'No'),
	   (41,'Sales','Manager',8500,'No',4,'No'),
	   (24,'Research & Development','Laboratory Technician',5000,'No',4,'No'),
	   (35,'Sales','Sales Executive',6000,'No',2,'No'),
	   (29,'Research & Development','Manufacturing Director',7200,'No',2,'No'),
	   (38,'Human Resources','HR Manager',7800,'Yes',2,'Yes'),
	   (26,'Sales','Sales Representative',2800,'Yes',2,'Yes'),
	   (45,'Research & Development','Research Director',9500,'No',4,'No');
SELECT * FROM employee;

-- Q-1 Find the total number of employees in the company.
SELECT employee, COUNT(*) AS total_employees
FROM employee
GROUP BY employee;
-- Q-2 Display all unique departments in the company.
SELECT DISTINCT department 
FROM employee;
-- Q-3 Display the details of all employees who work in the Sales department.
SELECT employee 
FROM employee
WHERE department = 'Sales';
-- Q-4 Find the names of departments where employees earn a monthly income greater than 5,000. (Display the department and monthly income.)
SELECT department, monthly_income
FROM employee
WHERE monthly_income > 5000;
-- Q-5 Display all employees whose job satisfaction rating is 4 or higher.
SELECT age,department,job_role,job_satisfaction
FROM employee
WHERE job_satisfaction >= 4;
-- Q-6 Find the total number of employees who have left the company.
SELECT COUNT(*) AS total_employee
FROM employee
WHERE attrition = 'Yes';
-- Q-7 Find the total number of employees in each department.
SELECT department, COUNT(*) AS total_employee
FROM employee
GROUP BY department;
-- Q-8 Calculate the average monthly income for each department.
SELECT department , AVG(monthly_income) AS monthly_income
FROM employee
GROUP BY department;
-- Q-9 Find the number of employees who have left the company in each department.
SELECT department, COUNT(*) AS number_of_employees
FROM employee
WHERE attrition = 'Yes'
GROUP BY department;
-- Q-10 Display departments having more than 3 employees.
SELECT department, COUNT(*) AS employees
FROM employee
GROUP BY department
HAVING COUNT(*) > 3;
-- Q-11 Find the employee with the highest monthly income.
SELECT employee_id,department,job_role,monthly_income
FROM employee
WHERE monthly_income = (
          SELECT MAX(monthly_income)
		  FROM employee
);
-- Q-12 Find the department with the lowest average monthly income.
SELECT department,AVG(monthly_income) AS average_income
FROM employee
GROUP BY department
ORDER BY average_income ASC
LIMIT 1;
-- Q13 Find employees whose monthly income is between 4,000 and 8,000, inclusive.
SELECT employee_id,department,job_role,monthly_income 
FROM employee
WHERE monthly_income BETWEEN 4000 AND 8000;
-- Q-14 Calculate the percentage of employees who have left the company.
SELECT 
     (COUNT(*) FILTER (WHERE attrition = 'Yes') * 100.0 / COUNT(*)) AS percentage_of_employees
FROM employee;
-- Q-15 Display departments in descending order of average monthly income.
SELECT department,AVG(monthly_income) AS average_monthly_income
FROM employee
GROUP BY department
ORDER BY average_monthly_income DESC;
-- Q-16 Find the second-highest monthly income.
SELECT 
    employee_id,
	department,
	job_role,
	monthly_income
FROM employee
WHERE monthly_income = (
     SELECT MAX(monthly_income)
	 FROM employee
	 WHERE monthly_income < (
           SELECT MAX(monthly_income)
		   FROM employee
	 )
);
-- Q-17 Find employees whose monthly income is higher than the overall average monthly income.
SELECT 
      employee_id,
	  department,
	  job_role,
	  monthly_income
FROM employee
WHERE monthly_income > (
              SELECT AVG(monthly_income) 
			  FROM employee
);
-- Q-18 Find the department with the highest average monthly income.
SELECT department, AVG(monthly_income) AS average_monthly_income
FROM employee
GROUP BY department
ORDER BY average_monthly_income DESC
LIMIT 1;
-- Q-19 Find employees whose monthly income is higher than the average monthly income of their own department.
SELECT 
      employee_id,
	  department,
	  job_role,
	  monthly_income
FROM employee e
WHERE monthly_income > (
         SELECT AVG(monthly_income)
		 FROM employee
		 WHERE department = e.department
);
-- Q-20 Find the attrition rate for each department.
SELECT 
     department,
     (COUNT(*) FILTER(WHERE attrition = 'Yes') * 100.0 / COUNT(*)) AS attrition_rate
FROM employee
GROUP BY department;
-- Q-21 Find the job role with the highest average monthly income.
SELECT job_role, AVG(monthly_income) AS average_monthly_income
FROM employee
GROUP BY job_role
ORDER BY average_monthly_income DESC
LIMIT 1;
-- Q-22 Find the department with the highest attrition count.
SELECT department, COUNT(*) AS attrition
FROM employee
WHERE attrition = 'Yes'
GROUP BY department
ORDER BY attrition DESC
LIMIT 1;
-- Q-23 Find the percentage of employees who have left in each department.
SELECT 
      department, COUNT(*) AS total_employees, COUNT(*) FILTER (WHERE attrition = 'Yes') AS attrition,
	  (COUNT(*) FILTER (WHERE attrition = 'Yes') * 100.0 / COUNT(*)) AS percentage_of_employees
FROM employee
GROUP BY department;
-- Q-24 Identify departments where no employees have left the company.
SELECT department, COUNT(*) AS total_employees
FROM employee
GROUP BY department
HAVING COUNT(*) FILTER (WHERE attrition = 'Yes') = 0;     
-- Q-25 Find the salary distribution across income categories.
SELECT
      category,
	  COUNT(*) AS total_eployees
FROM (
    SELECT
	  CASE
          WHEN monthly_income < 4000 THEN 'Low Income'
          WHEN monthly_income BETWEEN 4000 AND 7000 THEN 'Medium Income'
	      ELSE 'High Income'
	  END AS category 
	FROM employee
) AS income_categories
GROUP BY category
ORDER BY category;
