--leetcode
-- 1)Calculate the average selling price for each product based on units sold, returning 0 for products with no sales and rounding the result to 2 decimal places.
select p.product_id,ifnull(round(sum(p.price * u.units) / sum(u.units), 2),0) as average_price
from prices p
left join unitssold u on p.product_id=u.product_id
and u.purchase_date between p.start_date and p.end_date
group by p.product_id;

-- 2)Find the number of times each student attended each subject exam, ordered by student ID and subject name.
select s.student_id,s.student_name,ss.subject_name,count(e.student_id) as attended_exams
from students s 
cross join subjects ss
left join examinations e on s.student_id=e.student_id
and ss.subject_name=e.subject_name
group by s.student_id,s.student_name,ss.subject_name
order by s.student_id,ss.subject_name;

--3) Calculate the average years of experience of employees working on each project, rounded to 2 decimal places.
select p.project_id,round(avg(e.experience_years) ,2)as average_years
from project p 
join employee e on p.employee_id=e.employee_id
group by p.project_id;

--4) Find the names of managers who have at least five direct reports.
select e2.name 
from employee e1
join employee e2 on e1.managerId=e2.id
group by e2.id,e2.name
having count(*)>=5;

--5) Calculate the confirmation rate for each user as confirmed requests divided by total requests, returning 0 for users with no requests and rounding to 2 decimal places.
select s.user_id ,ifnull(round(avg(c.action='confirmed'),2),0) as confirmation_rate
from signups s 
left join confirmations c on s.user_id=c.user_id
group by s.user_id;

--6) Calculate the percentage of users registered in each contest, rounded to 2 decimal places, and order the results by percentage (descending) and contest ID (ascending).
select contest_id, round(count(user_id) * 100.0/ (select count(*)from users),2) as percentage
from register 
group by contest_id
order by percentage desc,contest_id ;

--ssms(own database- organization)
--7) write a query to find nth highest salary (5th highest salary)
select employee_id,first_name+' '+last_name as name , salary
from employee e1
where 4=(select count(distinct(salary)) from employee e2 where e1.salary<e2.salary) ;
