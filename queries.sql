-- queries.sql
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    p.pay_period,
    p.base_salary,
    p.overtime_pay,
    p.bonus,
    p.deductions,
    (p.base_salary + p.overtime_pay + p.bonus - p.deductions) AS net_pay
FROM 
    employees e
JOIN 
    payroll p ON e.employee_id = p.employee_id
WHERE 
    p.pay_period = '2025-06-01';
