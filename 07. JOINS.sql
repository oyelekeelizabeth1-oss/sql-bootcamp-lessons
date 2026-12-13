-- JOINS
SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

-- JOINS can represent INNER JOIN

SELECT dem.employee_id, age, occupation
FROM employee_demographics  AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
    
    -- OUTER JOINS
    
    SELECT *
FROM employee_demographics  AS dem
LEFT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
    
    
    SELECT *
FROM employee_demographics  AS dem
RIGHT JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
    
    
    -- SELF JOIN 
    SELECT *
    FROM employee_salary emp1
    JOIN employee_salary emp2
		ON emp1.employee_id + 1 = emp2.employee_id;
        
        SELECT emp1.employee_id AS emp_santa,
        emp1.first_name AS emp_first_name_santa,
        emp1.last_name AS emp_last_name_santa,
        emp2.employee_id AS emp_name,
        emp2.first_name AS emp_first_name,
        emp2.last_name AS emp_last_name
    FROM employee_salary emp1
    JOIN employee_salary emp2
		ON emp1.employee_id + 1 = emp2.employee_id;
        
        
        -- JOINING MULTIPLE TABLES TOGETHER
        
        SELECT *
FROM employee_demographics  AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
    INNER JOIN parks_departments AS pd
		ON sal.dept_id = pd.department_id;
    
    
    SELECT *
    FROM parks_departments;
