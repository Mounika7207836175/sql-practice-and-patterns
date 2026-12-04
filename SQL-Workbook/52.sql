CREATE DATABASE Learning_DB;

CREATE TABLE orders (
  order_id INT,
  customer_id INT,
  order_date VARCHAR(100),
  amount DECIMAL(10,2),
  status VARCHAR(100)
);
INSERT INTO orders VALUES
  (101, 1, '2024-01-05', 250, 'Delivered'),
  (102, 2, '2024-01-07', 120.5, 'Delivered'),
  (103, 1, '2024-01-15', 300, 'Cancelled'),
  (104, 3, '2024-02-01', 450, 'Delivered'),
  (105, 4, '2024-02-10', 80, 'Pending'),
  (106, 2, '2024-02-14', 220, 'Delivered'),
  (107, 1, '2024-03-03', 150, 'Delivered'),
  (108, 5, '2024-03-09', 500, 'Delivered'),
  (109, 3, '2024-03-15', 60, 'Cancelled'),
  (110, 6, '2024-03-28', 340, 'Delivered'),
  (111, 2, '2024-04-02', 90, 'Pending'),
  (112, 1, '2024-04-11', 410, 'Delivered'),
  (113, 5, '2024-04-20', 275, 'Delivered'),
  (114, 3, '2024-05-06', 130, 'Delivered');

select customer_id,count(order_id) as orders from orders
group by customer_id
having orders>=2;

--using window functions
select distinct customer_id,
count(order_id) over(partition by customer_id) as orders
from orders
qualify orders>=2
order by customer_id;
