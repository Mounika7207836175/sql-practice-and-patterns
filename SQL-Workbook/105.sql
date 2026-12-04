CREATE TABLE Friends (
  PersonName VARCHAR(100),
  FriendName VARCHAR(100)
);
INSERT INTO Friends VALUES
  ('Alice', 'John'),
  ('John', 'Emma'),
  ('Emma', 'Alice'),
  ('David', 'Sarah'),
  ('Sarah', 'Alice');

select personname,count(personname) from (
select personname,friendname from friends
union all
select friendname, personname from friends
)
group by personname
having count(personname)>=3

select personname,count(personname) from (
select personname,friendname from friends
union
select friendname, personname from friends
)
group by personname
having count(*)>=3;

--CTE and self join approach

with PersonCTE as(select f1.personname as Person from friends f1
union
select f2.friendname as person from friends f2),

friends_countCTE as (
select p.person,
  count(distinct
      case when p.person=f.personname then f.friendname
           when p.person =f.friendname then f.personname END
  ) as total_friedns from 
    personCTE p join friends f
    on p.person=f.personname or 
    p.person=f.friendname
    group by p.person
)
select * from friends_countCTE
where total_friedns>=3;


    