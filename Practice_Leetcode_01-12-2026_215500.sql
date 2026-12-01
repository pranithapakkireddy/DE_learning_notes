--leetcode
--1) Report the names and bonus amounts of employees who received a bonus less than 1000 or did not receive any bonus.
select e.name,b.bonus 
from employee e 
left join bonus b on e.empId=b.empId
where b.bonus<1000 or b.bonus is null;

-- 2)Report movies with odd-numbered IDs and a description other than 'boring', ordered by rating in descending order.
where id%2 <>0 and description <> 'boring'
order by rating desc;

-- 3)Calculate the number of unique subjects taught by each teacher.
select teacher_id,count(distinct subject_id) as cnt
from teacher 
group by teacher_id;

-- 4)Find the second highest distinct salary; return NULL if no second highest salary exists.
select max(salary) as SecondHighestSalary 
from employee where salary<(select max(salary) from employee);

--own database
--5)write a sql query using a cte to display the department id,employee count,average salary and total salary 
--of departments having at least 4 employees and an average salary greater than 60000 sorted by total salary in descending order
with dept_salary as 
(select department_id,count(*) as employee_count,avg(salary) as avg_salary,sum(salary) as total_salary 
from employee group by department_id)
select department_id,employee_count,avg_salary,total_salary 
from dept_salary
where employee_count>=4 and avg_salary>60000
order by total_salary desc;
