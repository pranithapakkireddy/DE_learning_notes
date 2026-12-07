--leetcode
-- 1)Report each employee's primary department; for employees in only one department, report their sole department.
select employee_id,department_id 
from employee
where primary_flag='Y'
union 
select employee_id,department_id
from employee
group by employee_id
having count(*)=1;

--2) Determine whether each set of three line segments can form a triangle based on the triangle inequality theorem.
select x,y,z,
case
when x+y>z and x+z>y and y+z>x then 'Yes'
else 'No'
end as triangle 
from triangle;

--3) Find all sales records that occurred in the first year each product was sold, returning the product ID, first year, quantity, and price.
select product_id,year as first_year,quantity,price
from sales 
where (product_id,year)in (
    select product_id,min(year)
    from sales
    group by product_id
);

--4) Find the IDs of employees who earn less than 30000 and whose manager is no longer present in the Employees table, ordered by employee ID.
select employee_id
from employees
where salary<30000
and manager_id is not null and manager_id not in (
    select employee_id 
    from employees
)
order by employee_id;
