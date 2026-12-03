--leetcode
-- 1)Find all classes that have at least five enrolled students.
select class
from courses 
group by class 
having count(class)>=5;

-- 2)Count the number of followers for each user and return the results sorted by user ID in ascending order.
select user_id, count(follower_id) as followers_count
from followers 
group by user_id
order by user_id ;

--3) Find the daily active user count for each day in the 30-day period ending on 2019-07-27, where a user is active if they performed at least one activity on that day.
select activity_date as day, count(distinct user_id) as active_users
from activity 
where activity_date between '2019-06-28'and'2019-07-27'
group by activity_date;
