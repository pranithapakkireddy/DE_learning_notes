--leetcode
--1)Find the largest number that appears exactly once in the table; return NULL if no such number exists.
select max(num) as num
from(select num
from MyNumbers 
group by num
having count(1)=1) as a;

--2) Format each user's name so that only the first letter is uppercase and all remaining letters are lowercase, ordered by user ID.
select user_id,concat(upper(substr(name,1,1)),lower(substr(name,2))) as name 
from users
order by user_id ;

--3) Calculate the quality and poor query percentage for each query name, rounding both values to 2 decimal places.
select query_name,round(avg(rating/position),2)as quality, round(100*avg(case 
when rating<3 then 1 
else 0 end),2) as poor_query_percentage
from queries
group by query_name;

--4) Report each manager's ID, name, direct report count, and the average age of their direct reports rounded to the nearest integer.
select e.employee_id, e.name,
count(r.employee_id) as reports_count,
round(avg(r.age)) as average_age
from Employees e
join Employees r on e.employee_id = r.reports_to
group by e.employee_id, e.name
order by e.employee_id;
