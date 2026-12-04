CREATE TABLE Triangles (
  CombinationID INT,
  SideID VARCHAR(100),
  SideLength INT
);
INSERT INTO Triangles VALUES
  (1, 'A', 3),
  (1, 'B', 4),
  (1, 'C', 5),
  (2, 'A', 2),
  (2, 'B', 3),
  (2, 'C', 6),
  (3, 'A', 13),
  (3, 'B', 5),
  (3, 'C', 12);

WITH CTE as (
    select * from 
    (
    select t1.combinationid as CID,
    t1.sideid as sideID1, t1.sidelength as side_len1,
    t2.sideid as sideID2, t2.sidelength as side_len2
    from TRIANGLES t1
    join TRIANGLES t2
    on t1.combinationid=t2.combinationid AND 
       t1.sideid !=t2.sideid
    )
    pivot(
      max(side_len2)
      for sideid2 IN('A' as A,'B' as B,'C' as C)
    )
)
select CID from CTE
-- where side_len1*side_len1=(A*A)+(B*B)+(C*C); got null
-- to avoid nulls
WHERE side_len1 * side_len1 =
      COALESCE(A*A,0) +
      COALESCE(B*B,0) +
      COALESCE(C*C,0);
 

select coalesce(2*null,0);

select null*2;

 --no need of joining

 select combinationid from (
    select * from TRIANGLES
    pivot(
      max(sidelength)
      for SIDEID In ('A' as A,'B' as B,'C' as C)
    )
 )
 where greatest(A,B,C)*greatest(A,B,C) = 
       least(A,B,C) * least(A,B,C) + 
       (A+B+C - GREATEST(A,B,C)- LEAST(A,B,C))
       *
       (A+B+C -GREATEST(A,B,C) - LEAST(A,B,C))
       
select combinationId, 2*Max(sidelength)*MAX(sidelength),sum(sidelength*sidelength) from triangles
group by combinationid;
 
--apptoach 3
select combinationid
from triangles
group by combinationid
having 2*Max(sidelength)*MAX(sidelength)=sum(sidelength*sidelength);

--approach 4

select combinationid,
       MAX(CASE when sideId='A' then sidelength End) as A,
       MAX(CASE when sideId='B' then sidelength END) as B,
       MAX(CASE when sideId='C' then sidelength END) as C                
from triangles
group by combinationid
having 2*greatest(A,B,C)*GREATEST(A,B,C)=
        A*A+B*B+C*C;