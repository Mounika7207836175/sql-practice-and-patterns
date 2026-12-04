CREATE TABLE employees (
  emp_id INT,
  name VARCHAR(100),
  dept_id INT,
  salary INT,
  hire_date VARCHAR(100),
  manager_id INT,
  city VARCHAR(100)
);
INSERT INTO employees VALUES
  (1, 'Asha', 10, 60000, '2019-03-15', NULL, 'Hyderabad'),
  (2, 'Ravi', 10, 45000, '2020-07-01', 1, 'Mumbai'),
  (3, 'Meena', 20, 55000, '2018-11-20', 1, 'Delhi'),
  (4, 'Kiran', 20, 40000, '2021-01-10', 3, 'Hyderabad'),
  (5, 'Sneha', 30, 70000, '2017-05-05', 1, 'Bangalore'),
  (6, 'Arjun', 30, 52000, '2022-02-14', 5, 'Chennai'),
  (7, 'Divya', 10, 45000, '2021-09-09', 2, 'Mumbai'),
  (8, 'Rahul', 40, 38000, '2023-04-18', NULL, 'Delhi'),
  (9, 'Pooja', 20, 55000, '2020-12-25', 3, 'Hyderabad'),
  (10, 'Vikram', 30, 90000, '2016-08-30', 5, 'Pune'),
  (11, 'Nisha', 10, NULL, '2023-06-01', 2, 'Chennai'),
  (12, 'Tarun', NULL, 48000, '2022-10-10', NULL, 'Pune');

select name,dept_id,
CAST (case when dept_id=30 then (10/100*coalesce(salary,0)) 
     else (5/100*coalesce(salary,0)) end as number(10,0)) as bonus
from employees;
