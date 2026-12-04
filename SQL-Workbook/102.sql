
CREATE TABLE Countries (
  CountryID INT,
  CountryName VARCHAR(100)
);
INSERT INTO Countries VALUES
  (1, 'Singapore'),
  (2, 'United Kingdom'),
  (3, 'Australia'),
  (4, 'India'),
  (5, 'Bangladesh'),
  (6, 'China'),
  (7, 'New Zealand');

select * from countries
order by 
         CASE when countryname IN('India','New Zealand') then 0
         else 1
         END,
         COUNTRYNAME;


--for all cases
select countryid,countryname from (
select
Case when countryname LIKE 'India' then 0
     when countryname LIKE 'New Zealand' then 1
     else 2
     end as countrynameOrder,
     countryname,
     countryid
from countries
)
order by countrynameOrder,countryname ;

--same approach but just using window functions
select countryid,countryname
from(
select countryid,countryname,
       row_number() over(order by 
                         CASE when countryname LIKE 'India' then 1
                         when countryname LIKE 'New Zealand' then 2
                         else 3 end,countryname
                         ) as rowNum
from countries)
order by rowNum;
         

