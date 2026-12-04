--approach 1 using pivot
select sum(Delivered) as Delivered,
sum(Cancelled) as Cancelled,
sum(Pending) as Pending
from (
select * from orders
pivot(
  count(order_id)
  for status IN ('Delivered' as Delivered,'Cancelled' as Cancelled,'Pending' as Pending)
) AS P
)

--approach 2 using case when
select SUM(case when status='Delivered' then 1 else 0 end) as Delivered,
       sum(case when status='Cancelled' then 1 else 0 end) as Cancelled,
       sum(case when status='Pending' then 1 else 0 end) as Pendingord
from orders 

--approach 3 using count_if()
select count_if(status='Delivered') as Delivered,
count_if(status='Cancelled') as Cancelled,
count_if(status='Pending') as Pendingord
from orders 

--approach 4 using max 
select MAX(case when status='Delivered' then countings end) as Delivered,
       MAX(case when status='Cancelled' then countings end) as Cancelled,
       MAX(case when status='Pending' then countings end) as Pending
from(
select status, count(*) as countings from orders 
group by status
);