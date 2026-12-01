--leetcode 
--1) Find the IDs of dates where the temperature was higher than on the previous calendar day.
select w1.id 
from weather w1 
join weather w2 on datediff(w1.recordDate,w2.recordDate)=1
and w1.temperature>w2.temperature;

--2) Find the average processing time for each machine, calculated as the average of (end time − start time) across all its processes, rounded to 3 decimal places.
select a.machine_id,
round(avg(b.timestamp-a.timestamp),3) as processing_time
from activity a 
left join activity b on a.machine_id=b.machine_id and a.process_id=b.process_id
where a.activity_type='start' and b.activity_type='end'
group by a.machine_id;

--own database
--3)write a sql query to display each departments name, total employee count, no of high salary employees , medium salary employees, low salary employees
--and avg salary using case statements , aggregate functions, including departments with no employees and sorting by avg salary in descending order

select d.department_name,count(e.employee_id) as total_employees,
sum(case when e.salary>=80000 then 1 else 0 end) as high_salary,
sum(case when e.salary>=50000 then 1 else 0 end )as meduim_salary,
sum(case when e.salary<50000 then 1 else 0 end )as low_salary,
avg(e.salary) as avg_salary
from department d
left join employee e on d.department_id=e.department_id
group by d.department_id,d.department_name
order by avg_salary desc;
