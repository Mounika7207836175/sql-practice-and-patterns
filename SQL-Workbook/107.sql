CREATE TABLE Purchases (
  SerialID INT,
  CustID INT,
  ProductCode VARCHAR(100)
);
INSERT INTO Purchases VALUES
  (1, 100, 'A'),
  (2, 100, 'B'),
  (3, 100, 'C'),
  (4, 101, 'A'),
  (5, 101, 'D'),
  (6, 102, 'A'),
  (7, 102, 'B'),
  (8, 102, 'D'),
  (9, 103, 'A'),
  (10, 103, 'B'),
  (11, 103, 'C'),
  (12, 104, 'D');

--approach 1
select custId from(
select p1.custId, least(p1.productcode,p2.productcode) as comb1,
greatest(p1.productcode,p2.productcode) as comb2
from purchases p1 join purchases p2 
on p1.custid=p2.custid and
p1.productcode <> p2.productcode
where comb1='A' and comb2='B'
)
MINUS 
select custId from purchases
where productcode='C';

--approach 2
SELECT custId
FROM purchases
GROUP BY custId
HAVING
    SUM(CASE WHEN productcode = 'A' THEN 1 ELSE 0 END) > 0
    AND SUM(CASE WHEN productcode = 'B' THEN 1 ELSE 0 END) > 0
    AND SUM(CASE WHEN productcode = 'C' THEN 1 ELSE 0 END) = 0;
--or same approach but using count_if()
SELECT custId
FROM purchases
GROUP BY custId
HAVING
    COUNT_IF(productcode = 'A') > 0
    AND COUNT_IF(productcode = 'B') > 0
    AND COUNT_IF(productcode = 'C') = 0;
