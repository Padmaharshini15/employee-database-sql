-- Create Department Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

-- Create Employee Table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- Insert Departments
INSERT INTO Department VALUES (1, 'HR');
INSERT INTO Department VALUES (2, 'IT');
INSERT INTO Department VALUES (3, 'Finance');

-- Insert Employees
INSERT INTO Employee VALUES (101, 'Arun', 50000, 1);
INSERT INTO Employee VALUES (102, 'Meena', 70000, 2);
INSERT INTO Employee VALUES (103, 'Karthik', 60000, 2);
INSERT INTO Employee VALUES (104, 'Divya', 65000, 3);