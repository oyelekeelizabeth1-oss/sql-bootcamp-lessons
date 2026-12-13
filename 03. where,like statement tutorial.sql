-- WHERE CLAUSE

SELECT *
FROM employee_salary
WHERE first_name = 'Leslie'
; 


SELECT *
FROM employee_salary
WHERE salary >=50000 
;

SELECT *
FROM employee_demographics
WHERE gender != 'Female'
;

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
;


-- AND OR NOT -- LOGICAL OPERATORS
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'male'
OR first = 'Tom'
;


-- LIKE STATEMENT
-- % and _
SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1989%'
