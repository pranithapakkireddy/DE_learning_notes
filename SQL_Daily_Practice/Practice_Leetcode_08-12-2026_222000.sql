-- Find the customer IDs of customers who purchased every product listed in the Product table.
select customer_id
from customer 
group by customer_id
having count(distinct product_key)=(
    select count(*) from product
);

-- Swap the seat IDs of every pair of consecutive students, leaving the last student unchanged if the total number of students is odd.
select 
case 
when id%2=1 and id <> (select max(id) from seat) then id+1
when id%2=0 then id-1
else id 
end as id,student
from seat 
order by id;

-- Find all numbers that appear at least three times consecutively in the logs
select distinct l1.num as consecutivenums
from logs l1
join logs l2 on l1.id=l2.id-1
join logs l3 on l2.id =l3.id-1
where l1.num=l2.num and l2.num=l3.num;

-- Calculate the percentage of customers whose first order was an immediate order, rounded to 2 decimal places.
select round(avg(order_date=customer_pref_delivery_date)*100,2) as immediate_percentage 
from Delivery 
where (customer_id,order_date) in (
    select customer_id,min(order_date)
    from delivery 
    group by customer_id
);
