-- View all employees
SELECT * FROM Employee;

-- View employees with department names (JOIN)
SELECT e.emp_id, e.emp_name, e.salary, d.dept_name
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id;

-- Find average salary by department
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Find highest paid employee
SELECT * FROM Employee
WHERE salary = (SELECT MAX(salary) FROM Employee);

-- Count employees in each department
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM Department d
LEFT JOIN Employee e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;