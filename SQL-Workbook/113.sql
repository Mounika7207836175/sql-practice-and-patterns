CREATE or replace TABLE Brands (
  bid integer,
  category VARCHAR(100),
  brand_name VARCHAR(100)
);
INSERT INTO Brands VALUES
  (1,'Beverages', 'Coca Cola'),
  (2,NULL, 'Pepsi'),
  (3,NULL, 'Sprite'),
  (4,NULL, 'Fanta'),
  (5,'Snacks', 'Lays'),
  (6,NULL, 'Doritos'),
  (7,NULL, 'Kurkure');

--approach-1
select brand_name,
        category,
        last_value(category) IGNORE NULLS
        over(order by bid 
        rows between unbounded preceding AND current ROW) 
        as new_category
from brands;

--approach-2
select brand_name, category,
       CASE when category is NULL then
       LAG(category) IGNORE NULLS over(order by bid) 
       else 
       category end as new_category
from brands;

SHOW GIT REPOSITORIES;

