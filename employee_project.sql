Create database department;
use department;

create table employee(
Emp_id INT primary key,
Emp_name varchar(10),
Department varchar(10)
);

create table salary(
Emp_id INT primary key,
Total_Salary DECIMAL(10,2),
financial_year varchar(9)
);

create table performance(
Emp_id INT primary key,
ratings INT,
dax_score varchar(10)
);

INSERT INTO employee VALUES
(101, 'Amit', 'IT'),
(102, 'Neha', 'HR'),
(103, 'Ravi', 'Finance'),
(104, 'Sneha', 'IT'),
(105, 'Vikram', 'Sales'),
(106, 'Pooja', 'HR'),
(107, 'Arjun', 'Finance'),
(108, 'Meera', 'IT'),
(109, 'Karan', 'Sales');

INSERT INTO salary VALUES
(101, 55000, '2024-2025'),
(102, 48000, '2024-2025'),
(103, 60000, '2024-2025'),
(104, 75000, '2024-2025'),
(105, 50000, '2024-2025'),
(106, 47000, '2024-2025'),
(107, 62000, '2024-2025'),
(108, 80000, '2024-2025'),
(109, 52000, '2024-2025');

INSERT INTO performance VALUES
(101, 4, 'Good'),
(102, 3, 'Poor'),
(103, 5, 'Excellent'),
(104, 4, 'Good'),
(105, 3, 'Poor'),
(106, 2, 'Poor'),
(107, 5, 'Excellent'),
(108, 4, 'Good'),
(109, 3, 'Good');

select * from employee;
select * from salary;
select * from performance;

SELECT 
    e.Emp_id,
    e.Emp_name,
    e.Department,
    s.Total_Salary,
    s.financial_year
FROM employee e
JOIN salary s
ON e.Emp_id = s.Emp_id;

SELECT 
    e.Emp_id,
    e.Emp_name,
    p.dax_score
FROM employee e
JOIN performance p
ON e.Emp_id = p.Emp_id
WHERE p.dax_score IN ('Good', 'Excellent');

SELECT 
    e.Emp_id,
    e.Emp_name,
    e.Department,
    s.Total_Salary,
    s.financial_year,
    p.ratings,
    p.dax_score
FROM employee e
JOIN salary s
    ON e.Emp_id = s.Emp_id
JOIN performance p
    ON e.Emp_id = p.Emp_id;