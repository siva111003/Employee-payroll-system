-- insert_data.sql
INSERT INTO employees (employee_id, first_name, last_name, department_id) VALUES
(1, 'John', 'Doe', 101),
(2, 'Jane', 'Smith', 102),
(3, 'Alice', 'Johnson', 103);

INSERT INTO payroll (payroll_id, employee_id, pay_period, base_salary, overtime_pay, bonus, deductions) VALUES
(1, 1, '2025-06-01', 50000.00, 2000.00, 1500.00, 500.00),
(2, 2, '2025-06-01', 55000.00, 1000.00, 1000.00, 700.00),
(3, 3, '2025-06-01', 60000.00, 1500.00, 2000.00, 800.00);
