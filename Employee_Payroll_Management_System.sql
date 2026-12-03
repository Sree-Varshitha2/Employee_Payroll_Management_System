CREATE TABLE departments (
    dept_id NUMBER PRIMARY KEY,
    dept_name VARCHAR2(50)
);


CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50),
    job_role VARCHAR2(50),
    dept_id NUMBER,
    hire_date DATE,
    FOREIGN KEY (dept_id)
    REFERENCES departments(dept_id)
);


CREATE TABLE payroll (
    payroll_id NUMBER PRIMARY KEY,
    emp_id NUMBER,
    basic_salary NUMBER(10,2),
    bonus NUMBER(10,2),
    deductions NUMBER(10,2),
    FOREIGN KEY (emp_id)
    REFERENCES employees(emp_id)
);


INSERT INTO departments VALUES (1, 'IT');
INSERT INTO departments VALUES (2, 'HR');
INSERT INTO departments VALUES (3, 'Finance');
INSERT INTO departments VALUES (4, 'Sales');


INSERT INTO employees VALUES
(101, 'Rahul', 'Developer', 1, DATE '2023-01-10');

INSERT INTO employees VALUES
(102, 'Priya', 'HR Executive', 2, DATE '2022-05-15');

INSERT INTO employees VALUES
(103, 'Arjun', 'Analyst', 3, DATE '2021-08-20');

INSERT INTO employees VALUES
(104, 'Sneha', 'Tester', 1, DATE '2023-03-12');

INSERT INTO employees VALUES
(105, 'Kiran', 'Sales Executive', 4, DATE '2022-11-05');

INSERT INTO employees VALUES
(106, 'Anjali', 'Manager', 1, DATE '2020-02-18');

INSERT INTO employees VALUES
(107, 'Vikram', 'Accountant', 3, DATE '2021-06-25');

INSERT INTO employees VALUES
(108, 'Divya', 'Recruiter', 2, DATE '2024-01-08');


INSERT INTO payroll VALUES
(1, 101, 50000, 5000, 2000);

INSERT INTO payroll VALUES
(2, 102, 35000, 3000, 1000);

INSERT INTO payroll VALUES
(3, 103, 45000, 4000, 1500);

INSERT INTO payroll VALUES
(4, 104, 40000, 3500, 1000);

INSERT INTO payroll VALUES
(5, 105, 30000, 2500, 800);

INSERT INTO payroll VALUES
(6, 106, 70000, 10000, 3000);

INSERT INTO payroll VALUES
(7, 107, 42000, 3000, 1200);

INSERT INTO payroll VALUES
(8, 108, 32000, 2000, 500);

COMMIT;

SELECT * FROM employees;

SELECT e.emp_name, d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;

SELECT e.emp_name,
       p.basic_salary,
       p.bonus,
       p.deductions,
       (p.basic_salary + p.bonus - p.deductions)
       AS net_salary
FROM employees e
JOIN payroll p
ON e.emp_id = p.emp_id;

SELECT e.emp_name, p.basic_salary
FROM employees e
JOIN payroll p
ON e.emp_id = p.emp_id
WHERE p.basic_salary = (
    SELECT MAX(basic_salary)
    FROM payroll
);

SELECT e.emp_name, p.basic_salary
FROM employees e
JOIN payroll p
ON e.emp_id = p.emp_id
WHERE p.basic_salary = (
    SELECT MAX(basic_salary)
    FROM payroll
);

SELECT MAX(basic_salary) AS second_highest_salary
FROM payroll
WHERE basic_salary < (
    SELECT MAX(basic_salary)
    FROM payroll
);

SELECT d.dept_name,
       AVG(p.basic_salary) AS avg_salary
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
JOIN payroll p
ON e.emp_id = p.emp_id
GROUP BY d.dept_name;

SELECT e.emp_name, p.basic_salary
FROM employees e
JOIN payroll p
ON e.emp_id = p.emp_id
WHERE p.basic_salary > 40000;

SELECT d.dept_name,
       COUNT(e.emp_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT e.emp_name,
       p.basic_salary,
       DENSE_RANK() OVER (
           ORDER BY p.basic_salary DESC
       ) AS salary_rank
FROM employees e
JOIN payroll p
ON e.emp_id = p.emp_id;

SELECT e.emp_name,
       d.dept_name,
       p.basic_salary
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id
JOIN payroll p
ON e.emp_id = p.emp_id
WHERE p.basic_salary > (
    SELECT AVG(p2.basic_salary)
    FROM employees e2
    JOIN payroll p2
    ON e2.emp_id = p2.emp_id
    WHERE e2.dept_id = e.dept_id
);