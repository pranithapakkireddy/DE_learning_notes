--leetcode
-- 1)Show each employee's unique ID and name, displaying NULL for employees without a unique ID.
select u.unique_id,e.name 
from employees e 
left join employeeuni u on e.id=u.id;

--2) Report the product name, sale year, and price for each sale by joining the Sales and Product tables.
select p.product_name,s.year,s.price
from sales s 
inner join product p on s.product_id=p.product_id;

--3) Delete duplicate email records, keeping only the record with the smallest ID for each unique email.
delete from Person
where id not in (select min(id) from (select * from Person) as p group by email);

--4) Find the customer IDs and the number of visits made without any corresponding transactions.
select v.customer_id,count(v.visit_id) as count_no_trans
from visits v
left join transactions t on v.visit_id=t.visit_id
where t.transaction_id is null
group by v.customer_id;

--own database
--5)write a sql query to display each department's name,number of unique employees assigned to projects,number of unique projects,
--and total hours worked , including departments with no project contributions, replacing null totals with 0, 
--and sorting by total hours in descending order
select d.department_name,count(distinct p.employee_id) as employee_count,count(distinct p.project_id) as project_count,
isnull(sum(p.hours_worked),0) as total_hours
from department d
left join employee e on d.department_id=e.department_id
left join employee_project p on e.employee_id=p.employee_id
group by d.department_id,d.department_name
order by total_hours desc;

