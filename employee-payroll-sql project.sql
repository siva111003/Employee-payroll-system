
-- Use Payroll Database
CREATE DATABASE IF NOT EXISTS payroll;
USE payroll;

-- Department Table
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

-- Employees Table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    job_title VARCHAR(100) NOT NULL,
    hire_date DATE NOT NULL,
    contact_number VARCHAR(15),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Salaries Table
CREATE TABLE IF NOT EXISTS salaries (
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    basic_salary DECIMAL(10,2),
    hra DECIMAL(10,2),
    other_allowances DECIMAL(10,2),
    deductions DECIMAL(10,2),
    month_year VARCHAR(7), -- Format: 'YYYY-MM'
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT,
    date DATE,
    status ENUM('Present', 'Absent', 'Leave'),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Insert into Departments
INSERT INTO departments (department_name) VALUES 
('HR'), 
('Finance'), 
('Engineering'), 
('Sales');

-- Insert into Employees
INSERT INTO employees (employee_name, department_id, job_title, hire_date, contact_number) VALUES 
('Rahul Mehra', 3, 'Software Engineer', '2022-03-15', '9876543210'),
('Sneha Kapoor', 1, 'HR Manager', '2021-01-10', '9123456789'),
('Arjun Rao', 4, 'Sales Executive', '2023-06-05', '9988776655');

-- Insert into Salaries
INSERT INTO salaries (employee_id, basic_salary, hra, other_allowances, deductions, month_year) VALUES 
(1, 50000, 10000, 5000, 2000, '2025-06'),
(2, 60000, 12000, 4000, 2500, '2025-06'),
(3, 40000, 8000, 3000, 1500, '2025-06');

-- Net Salary per Employee
SELECT
    e.employee_name,
    s.month_year,
    s.basic_salary + s.hra + s.other_allowances - s.deductions AS net_salary
FROM employees e
JOIN salaries s ON e.employee_id = s.employee_id;

-- Total Payroll per Month
SELECT
    month_year,
    SUM(basic_salary + hra + other_allowances - deductions) AS total_payroll
FROM salaries
GROUP BY month_year;

-- Salary Breakdown with Department
SELECT
    e.employee_name,
    d.department_name,
    s.basic_salary,
    s.hra,
    s.other_allowances,
    s.deductions
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN salaries s ON e.employee_id = s.employee_id;
