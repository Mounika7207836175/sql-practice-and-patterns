use database learning_db;

CREATE TABLE products (
  product_id INT,
  product_name VARCHAR(100),
  category VARCHAR(100),
  price INT,
  stock INT
);
INSERT INTO products VALUES
  (1, 'Laptop', 'Electronics', 55000, 15),
  (2, 'Phone', 'Electronics', 25000, 40),
  (3, 'Headphones', 'Electronics', 2500, 100),
  (4, 'Desk', 'Furniture', 7000, 12),
  (5, 'Chair', 'Furniture', 3500, 30),
  (6, 'Notebook', 'Stationery', 60, 500),
  (7, 'Pen', 'Stationery', 10, 1000),
  (8, 'Backpack', 'Accessories', 1800, 0);

select product_name, Round(price/
(CASE WHEN stock!=0 then stock else NUll end) ,2) as price_per_unit
from products;

--app 2 using NULLIF()
select product_name, ROUND(price/NULLIF(stock,0) ,2) as price_per_unit
from products;