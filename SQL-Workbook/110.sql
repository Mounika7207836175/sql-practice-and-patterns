use database learning_db;

select ROUND(AVG(salary),2) as avg_with_nulls, 
ROUND(AVG(COALESCE(salary,0)), 2) as average_without_nulls from employees;