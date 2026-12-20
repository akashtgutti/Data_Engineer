
--This is a very important SQL interview question based on a Correlated Subquery.

--Your query finds employees whose salary is greater than the average salary of their respective department.

--Let's understand it step by step.
--select * from employees;


select department, avg(salary) from employees group by Department;



select employeeid, firstname, department, salary from employees as e where salary >
(select avg(salary) from employees as m where e.department = m.department group by department);